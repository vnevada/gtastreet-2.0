import { Suspense, useRef, useState, useEffect } from "react";
import { TransformControls } from "@react-three/drei";
import { useNuiEvent, fetchNui } from "../nui-events";
import { Mesh, MathUtils } from "three";

export const TransformComponent = () => {
  const mesh = useRef<Mesh>(null!);
  const [currentEntity, setCurrentEntity] = useState<number>();
  const [editorMode, setEditorMode] = useState<
    "translate" | "rotate" | undefined
  >("translate");
  const [allahuEkber, setMyAllah] = useState(false);
  const [itemUniqueCode, setUniqueCode] = useState<number>();

  const handleObjectDataUpdate = () => {
    const entity = {
      handle: currentEntity,
      position: {
        x: mesh.current.position.x,
        y: -mesh.current.position.z,
        z: mesh.current.position.y - 0.5,
      },
      rotation: {
        x: MathUtils.radToDeg(mesh.current.rotation.x),
        y: MathUtils.radToDeg(-mesh.current.rotation.z),
        z: MathUtils.radToDeg(mesh.current.rotation.y),
      },
    };
    fetchNui("moveEntity", entity);
  };

  useNuiEvent("setHouseEntity", (entity: any) => {    
    setCurrentEntity(entity.handle);
    setMyAllah(entity.isNew);

    if (!entity.handle) {
      return;
    }

    setUniqueCode(entity.hash);


    mesh.current.position.set(
      entity.position.x,
      entity.position.z + 0.5,
      -entity.position.y
    );

    mesh.current.rotation.order = "YZX";
    mesh.current.rotation.set(
      MathUtils.degToRad(entity.rotation.x),
      MathUtils.degToRad(entity.rotation.z),
      MathUtils.degToRad(entity.rotation.y)
    );
    
  });

  useEffect(() => {
    const keyHandler = (e: KeyboardEvent) => {
      switch (e.code) {
        case "KeyR":
          if(currentEntity !== undefined){
            if (editorMode == "rotate") return;
            setEditorMode("rotate");
            fetchNui("swapMode", { mode: "rotate" });
            break;
          }
        case "KeyW":
          if(currentEntity !== undefined){
            if (editorMode == "translate") return;
            setEditorMode("translate");
            fetchNui("swapMode", { mode: "Translate" });
            break;
          }
        case "Enter":
          if(currentEntity !== undefined){
            fetchNui("finishEdit", {handle: currentEntity, isNew: allahuEkber, itemcode: itemUniqueCode});
            const editorDiv = document.querySelector('.HouseObjectEditor') as HTMLElement;
            if (editorDiv !== null) {
              editorDiv.style.display = 'none';
            }
            break;
          }
        case "AltLeft":
          if(currentEntity !== undefined){
            fetchNui("placeOnGround", {handle: currentEntity});
            break;
          }
          default:
          break;
      }
    };
    window.addEventListener("keyup", keyHandler);
    return () => window.removeEventListener("keyup", keyHandler);
  });

  return (
    <>
      <Suspense fallback={<p>Loading 0r-house</p>}>
        {currentEntity != null && (
          <TransformControls
            size={0.5}
            object={mesh}
            mode={editorMode}
            onObjectChange={handleObjectDataUpdate}
          />
        )}
        <mesh ref={mesh} />
      </Suspense>
    </>
  );
};
