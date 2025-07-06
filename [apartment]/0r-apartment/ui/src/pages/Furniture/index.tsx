import { useEffect, useRef, useState } from "react";
import useData from "../../hooks/useData";
import useLocales from "../../hooks/useLocales";
import classNames from "classnames";
import { HiTemplate } from "react-icons/hi";
import { FaEye, FaPlus } from "react-icons/fa";
import { debounce } from "../../utils/misc";
import { fetchNui } from "../../utils/fetchNui";
import { FurnitureProps, OwnedFurnitureProps } from "../../types/BasicTypes";
import { IoMdResize } from "react-icons/io";
import { FaCircleDollarToSlot } from "react-icons/fa6";
import { LuWarehouse } from "react-icons/lu";
import { PiSelectionForeground } from "react-icons/pi";
import { FaLocationCrosshairs } from "react-icons/fa6";

export const Furniture: React.FC = () => {
  const { locale } = useLocales();
  const {
    furnitureItems,
    furnituresSave,
    ownedFurnitures,
    buyNewFurniture,
    previewFurniture,
    reSellFurniture,
    ownedFurniturePlaceGround,
    ownedFurniturePutInStorage,
    ownedFurnitureEdit,
  } = useData();

  const searchRef = useRef<HTMLInputElement>(null);
  const [o_page, setOPage] = useState<"purchase" | "owned" | "owned-detail">(
    "purchase"
  );
  const [subPage, setSubPage] = useState<"category" | "items">("category");
  const [selectedCategory, setSelectedCategory] = useState<string>();
  const [searchAny, setSearchAny] = useState<string | null>(null);

  const [ownedDetail, setOwnedDetail] = useState<OwnedFurnitureProps | null>(
    null
  );

  const [sMovement, setMovement] = useState<number>(0.01);
  const [sRotation, setRotation] = useState<number>(0.4);
  const [sSize, setSize] = useState<number>(1.0);

  useEffect(() => {
    const handleKeyPress = (event: KeyboardEvent) => {
      if (event.key === "CapsLock") {
        fetchNui("nui:setNuiFocusToFalse");
      }
    };
    document.addEventListener("keydown", handleKeyPress);
    return () => {
      document.removeEventListener("keydown", handleKeyPress);
    };
  }, []);

  useEffect(() => {
    setOwnedDetail(null);
  }, [ownedFurnitures]);

  const handleClickOwnedFurniture = (
    e: React.MouseEvent<HTMLButtonElement>,
    f: OwnedFurnitureProps
  ) => {
    e.preventDefault();
    setOwnedDetail(f);
    setOPage("owned-detail");
  };

  const handleGoBackOwned = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    setOPage("owned");
    setOwnedDetail(null);
  };

  const handleSelectCategory = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    setSearchAny(null);
    if (searchRef.current) searchRef.current.value = "";
    setSelectedCategory(e.currentTarget.getAttribute("data-category") || "");
    setSubPage("items");
  };

  const handleGoBackCategories = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    setSearchAny(null);
    if (searchRef.current) searchRef.current.value = "";
    setSubPage("category");
    setSelectedCategory("");
  };

  const handleSaveButton = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    furnituresSave();
  };

  const handleSearchInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const input = e.currentTarget;
    const value = input.value.trim();
    if (value.length > 0) {
      setSearchAny(value);
    } else {
      setSearchAny(null);
    }
  };

  const debouncedOnChangeMovement = (
    e: React.ChangeEvent<HTMLInputElement>
  ) => {
    setMovement(parseFloat(e.target.value));
    const debouncedLogMovement = debounce(() => {
      fetchNui("nui:updateMovementSpeed", sMovement, true);
    }, 1000);
    debouncedLogMovement();
  };
  const debouncedOnChangeRotation = (
    e: React.ChangeEvent<HTMLInputElement>
  ) => {
    setRotation(parseFloat(e.target.value));
    const debouncedLogMovement = debounce(() => {
      fetchNui("nui:updateMovementRotation", sRotation, true);
    }, 1000);
    debouncedLogMovement();
  };
  const debouncedOnChangeSize = (e: React.ChangeEvent<HTMLInputElement>) => {
    setSize(parseFloat(e.target.value));
    const debouncedLogMovement = debounce(() => {
      fetchNui("nui:updateObjectSize", sSize, true);
    }, 1000);
    debouncedLogMovement();
  };
  const handleBuyNewFurniture = (
    e: React.MouseEvent<HTMLButtonElement>,
    furniture: FurnitureProps
  ) => {
    e.preventDefault();
    buyNewFurniture(furniture);
  };
  const handlePreviewFurniture = (
    e: React.MouseEvent<HTMLButtonElement>,
    furniture: FurnitureProps
  ) => {
    e.preventDefault();
    previewFurniture(furniture);
  };

  const handleOwnedFurnitureReSell = (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    setOPage("owned");
    if (!ownedDetail) return;
    reSellFurniture(ownedDetail);
    setOwnedDetail(null);
  };

  const handleOwnedFurniturePlaceGround = (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    setOPage("owned");
    if (!ownedDetail) return;
    let category;
    for (const key in furnitureItems) {
      const items = furnitureItems[key].items;
      for (const item of items) {
        if (item.model === ownedDetail.model) {
          category = key;
          break;
        }
      }
      if (category) {
        break;
      }
    }
    if (!category) return;
    ownedFurniturePlaceGround(ownedDetail, category);
    setOwnedDetail(null);
  };

  const handleFurniturePutInStorage = (
    e: React.MouseEvent<HTMLButtonElement>
  ) => {
    e.preventDefault();
    setOPage("owned");
    if (!ownedDetail) return;
    ownedFurniturePutInStorage(ownedDetail);
    setOwnedDetail(null);
  };

  const handleOwnedFurnitureEdit = (e: React.MouseEvent<HTMLButtonElement>) => {
    e.preventDefault();
    setOPage("owned");
    if (!ownedDetail) return;
    let category;
    for (const key in furnitureItems) {
      const items = furnitureItems[key].items;
      for (const item of items) {
        if (item.model === ownedDetail.model) {
          category = key;
          break;
        }
      }
      if (category) {
        break;
      }
    }
    if (!category) return;
    ownedFurnitureEdit(ownedDetail, category);
    setOwnedDetail(null);
  };

  return (
    <div
      className="w-full h-full p-10"
      style={{
        background:
          "radial-gradient(circle, rgba(255,255,255,0) 28%, rgba(0,0,0,0.4542191876750701) 75%)",
      }}
    >
      <div className="relative w-full h-full">
        <div
          className="w-full absolute bg-cover h-10"
          style={{ backgroundImage: "url(images/celtik_2.png)" }}
        ></div>
        <div className="h-[3px] bg-white rounded w-[160px] mx-auto select-none z-0"></div>
        <div className="flex items-center justify-center gap-2 mt-2 z-50 relative">
          <button
            onClick={handleSaveButton}
            className="py-2 px-4 rounded border border-solid border-white/[0.07] bg-282828/80 text-white/90 hover:text-white"
          >
            <h1 className="font-bold text-xs">{locale.text_save}</h1>
          </button>
        </div>
        <div className="w-full flex justify-between h-full">
          <div className="w-[260px] -ml-3.5 flex flex-col pb-32">
            <div className="flex gap-2">
              <div className="relative flex items-center justify-center">
                <img src="images/icons/ellipse_1.svg" alt="ellipse_1" />
                <div className="absolute flex items-center justify-center">
                  <img src="images/icons/polygon_3.svg" alt="polgon_3" />
                </div>
              </div>
              <div>
                <h1 className="text-13 font-bold">
                  {locale.text_furniture_list}
                </h1>
                <h1 className="text-11 font-medium text-white/50">
                  {locale.desc_furniture_list}
                </h1>
              </div>
            </div>
            <div className="mt-3 relative flex items-center">
              <input
                ref={searchRef}
                onChange={handleSearchInputChange}
                type="text"
                placeholder="Search by name..."
                className="w-full p-1.5 rounded border bg-282828/90 border-white/[0.07] ring-0 outline-none text-white/50 text-13 pr-8"
              />
              <img
                className="absolute right-2 w-4"
                src="images/icons/search.svg"
                alt="search"
              />
            </div>
            <div className="mt-3 flex gap-3 justify-between">
              <button
                onClick={() => setOPage("purchase")}
                className={classNames(
                  "w-full bg-282828/90 p-1.5 rounded border border-white/[0.07] hover:bg-4B",
                  { "!bg-4B": o_page == "purchase" }
                )}
              >
                <h1 className="text-sm font-medium">{locale.text_purchase}</h1>
              </button>
              <button
                onClick={() => setOPage("owned")}
                className={classNames(
                  "w-full bg-282828/90 p-1.5 rounded border border-white/[0.07] hover:bg-4B",
                  { "!bg-4B": o_page == "owned" }
                )}
              >
                <h1 className="text-sm font-medium">{locale.text_owned}</h1>
              </button>
            </div>
            <div className="mt-3 flex flex-col gap-1.5 overflow-y-auto pr-1 -mr-1">
              <>
                {o_page == "purchase" && (
                  <>
                    {subPage == "category" &&
                      Object.keys(furnitureItems)
                        .filter((key) => {
                          const value = furnitureItems[key];
                          return value.label
                            .toLowerCase()
                            .includes(searchAny?.toLowerCase() ?? "");
                        })
                        .map((key, i) => {
                          const category = furnitureItems[key];
                          return (
                            <button
                              key={i}
                              data-category={key}
                              onClick={handleSelectCategory}
                              className="bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1"
                            >
                              <img
                                src={`images/icons/folder_${(i % 8) + 1}.png`}
                                alt="folder"
                              />
                              <h1 className="text-13 font-medium first-letter:uppercase">
                                {category.label}
                              </h1>
                              <img
                                className="ml-auto rotate-180"
                                src="images/icons/arr_left.svg"
                                alt="arr_left"
                              />
                            </button>
                          );
                        })}
                    {subPage == "items" && selectedCategory && (
                      <>
                        <button
                          onClick={handleGoBackCategories}
                          className="cursor-pointer bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1 hover:text-white text-white/60"
                        >
                          <img
                            className="mt-0.5"
                            src="images/icons/arr_left.svg"
                            alt="arr_left"
                          />
                          <h1 className="text-sm font-medium">Back</h1>
                          <h1 className="ml-auto text-start font-medium text-sm text-69E785 first-letter:uppercase">
                            {selectedCategory}
                          </h1>
                        </button>
                        {furnitureItems[selectedCategory].items
                          .filter((value) =>
                            value.label
                              .toLowerCase()
                              .includes(searchAny?.toLowerCase() ?? "")
                          )
                          .map((item, i) => (
                            <div
                              key={i}
                              className="bg-282828/90 border border-white/[0.07] px-2 py-3 flex items-center rounded gap-1"
                            >
                              <HiTemplate />
                              <h1 className="text-sm font-medium">
                                {item.label}
                              </h1>
                              <div className="ml-auto flex gap-2 items-center">
                                <div className="flex gap-0.5 items-center">
                                  <h1 className="text-sm font-medium text-white/60">
                                    {item.price}
                                  </h1>
                                  <svg
                                    width="9"
                                    height="14"
                                    viewBox="0 0 9 14"
                                    fill="none"
                                    xmlns="http://www.w3.org/2000/svg"
                                  >
                                    <path
                                      id="$"
                                      d="M6.71636 6.6074C8.06862 7.20517 8.75202 8.08883 8.75202 9.2194C8.75202 10.8568 7.15257 12.1043 5.00059 12.1823L4.84064 13.2479H2.74682L2.95039 11.9094C1.88894 11.5455 1.00197 10.8568 0.478516 9.97311L2.5578 8.73858C2.73228 9.05046 2.95039 9.36234 3.3139 9.62224L3.61925 7.68598C3.35752 7.56903 3.12487 7.46507 3.02309 7.42608C1.97618 6.94527 0.885648 6.25653 0.885648 4.73611C0.871107 3.9694 1.191 3.28067 1.78715 2.74787C2.47055 2.1501 3.47384 1.78624 4.56438 1.74725L4.69524 0.837601H6.8036L6.60004 2.08512C7.487 2.42299 8.21402 3.03376 8.67932 3.80047L6.61458 4.91804C6.51279 4.73611 6.38193 4.54118 6.23653 4.41123L5.94572 6.26952C6.25107 6.39948 6.54187 6.52943 6.71636 6.6074ZM3.98276 5.41185L4.22995 3.82646C3.75011 3.94341 3.43022 4.19032 3.37206 4.52819C3.32844 4.7621 3.35752 5.09997 3.98276 5.41185ZM6.10566 9.4793C6.25107 9.10244 6.0475 8.75158 5.58221 8.51767L5.33502 10.0641C5.72761 9.9861 5.98934 9.79118 6.10566 9.4793Z"
                                      fill="rgba(255,255,255,0.6)"
                                    />
                                  </svg>
                                </div>
                                <button
                                  onClick={(e) =>
                                    handleBuyNewFurniture(e, item)
                                  }
                                  className="p-0.5 bg-69E785/90"
                                >
                                  <FaPlus className="text-white" />
                                </button>
                                <button
                                  onClick={(e) =>
                                    handlePreviewFurniture(e, item)
                                  }
                                  className="p-0.5 bg-9E91E0/90"
                                >
                                  <FaEye className="text-white" />
                                </button>
                              </div>
                            </div>
                          ))}
                      </>
                    )}
                  </>
                )}
              </>
              <>
                {o_page == "owned" &&
                  ownedFurnitures.map((furniture, i) => (
                    <button
                      key={i}
                      onClick={(e) => handleClickOwnedFurniture(e, furniture)}
                      className="cursor-pointer bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1"
                    >
                      <HiTemplate />
                      <h1 className="text-sm font-medium">{furniture.label}</h1>
                      <div className="ml-auto flex gap-3 items-center">
                        <img
                          className="rotate-180"
                          src="images/icons/arr_left.svg"
                          alt="arr_left"
                        />
                      </div>
                    </button>
                  ))}
              </>
              <>
                {o_page == "owned-detail" && (
                  <>
                    <button
                      onClick={handleGoBackOwned}
                      className="bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1 hover:text-white text-white/60"
                    >
                      <img
                        className="mt-0.5"
                        src="images/icons/arr_left.svg"
                        alt="arr_left"
                      />
                      <h1 className="text-sm font-medium">
                        {locale.text_back_to_owned}
                      </h1>
                      <h1 className="ml-auto text-start font-medium text-sm text-69E785 first-letter:uppercase">
                        {ownedDetail?.label}
                      </h1>
                    </button>
                    {ownedDetail?.isPlaced ? (
                      <>
                        <button
                          onClick={handleOwnedFurnitureEdit}
                          className="bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1 hover:text-white text-white/60"
                        >
                          <FaLocationCrosshairs />
                          <h1 className="text-sm font-medium">
                            {locale.edit_furniture}
                          </h1>
                          <div className="ml-auto flex gap-3 items-center">
                            <img
                              className="rotate-180"
                              src="images/icons/arr_left.svg"
                              alt="arr_left"
                            />
                          </div>
                        </button>
                        <button
                          onClick={handleFurniturePutInStorage}
                          className="bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1 hover:text-white text-white/60"
                        >
                          <LuWarehouse />
                          <h1 className="text-sm font-medium">
                            {locale.put_in_storage}
                          </h1>
                          <div className="ml-auto flex gap-3 items-center">
                            <img
                              className="rotate-180"
                              src="images/icons/arr_left.svg"
                              alt="arr_left"
                            />
                          </div>
                        </button>
                      </>
                    ) : (
                      <>
                        <button
                          onClick={handleOwnedFurnitureReSell}
                          className="bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1 hover:text-white text-white/60"
                        >
                          <FaCircleDollarToSlot />
                          <h1 className="text-sm font-medium">
                            {locale.text_resell}
                          </h1>
                          <div className="ml-auto flex gap-3 items-center">
                            <h1 className="text-sm font-medium">
                              {ownedDetail?.price} $
                            </h1>
                            <img
                              className="rotate-180"
                              src="images/icons/arr_left.svg"
                              alt="arr_left"
                            />
                          </div>
                        </button>
                        <button
                          onClick={handleOwnedFurniturePlaceGround}
                          className="bg-282828/90 border border-white/[0.07] hover:border-white/50 px-2 py-3 flex items-center rounded gap-1 hover:text-white text-white/60"
                        >
                          <PiSelectionForeground />
                          <h1 className="text-sm font-medium">
                            {locale.text_place_on_ground}
                          </h1>
                          <div className="ml-auto flex gap-3 items-center">
                            <img
                              className="rotate-180"
                              src="images/icons/arr_left.svg"
                              alt="arr_left"
                            />
                          </div>
                        </button>
                      </>
                    )}
                  </>
                )}
              </>
            </div>
          </div>
          <div className="w-[260px] -mr-3.5 flex flex-col pb-32 gap-3">
            <div className="flex gap-2 w-full justify-end">
              <div>
                <h1 className="text-13 font-bold text-right">
                  {locale.object_settings}
                </h1>
                <h1 className="text-11 font-medium text-white/50">
                  {locale.desc_object_settings}
                </h1>
              </div>
              <div className="relative flex items-center justify-center">
                <img src="images/icons/ellipse_3.svg" alt="ellipse_3" />
                <div className="absolute flex items-center justify-center">
                  <img src="images/icons/polygon_4.svg" alt="polgon_4" />
                </div>
              </div>
            </div>
            <div className="flex flex-col gap-1.5">
              <div className="p-3 border border-solid border-white/[0.07] bg-white/[0.09] rounded">
                <div className="flex items-center justify-between">
                  <div className="select-none">
                    <h1 className="text-white font-bold text-11 -mb-1 mt-1">
                      {locale.text_movement}
                    </h1>
                    <h1 className="text-white/40 font-bold text-11">
                      {locale.text_speed}
                    </h1>
                  </div>
                  <div className="flex items-center gap-2">
                    <div>
                      <img src="images/icons/movement.svg" alt="movement" />
                    </div>
                    <div
                      className="select-none py-1 px-2 w-14 border border-white text-center rounded-md"
                      style={{
                        background:
                          "radial-gradient(160.47% 125.93% at 50% 51.85%, rgba(255, 255, 255, 0.28) 0%, rgba(0, 0, 0, 0.00) 100%)",
                      }}
                    >
                      <h1 className="text-white font-bold text-13">
                        {sMovement}
                      </h1>
                    </div>
                  </div>
                </div>
                <div>
                  <label htmlFor="movementValue" className="sr-only">
                    Movement Value
                  </label>
                  <input
                    id="movementValue"
                    type="range"
                    value={sMovement}
                    onChange={debouncedOnChangeMovement}
                    min={0}
                    step={0.01}
                    max={5.0}
                    className="w-full h-1.5 rounded-lg appearance-none cursor-pointer bg-white/30 accent-white"
                  />
                </div>
              </div>
              <div className="p-3 border border-solid border-white/[0.07] bg-white/[0.09] rounded">
                <div className="flex items-center justify-between">
                  <div className="select-none">
                    <h1 className="text-white font-bold text-11 -mb-1 mt-1">
                      {locale.text_rotation}
                    </h1>
                    <h1 className="text-white/40 font-bold text-11">
                      {locale.text_speed}
                    </h1>
                  </div>
                  <div className="flex items-center gap-2">
                    <div className="relative flex items-center justify-center">
                      <img src="images/icons/ellipse_5.svg" alt="ellipse_5" />
                      <img
                        className="absolute"
                        src="images/icons/rotation.svg"
                        alt="rotation"
                      />
                    </div>
                    <div
                      className="select-none py-1 px-2 w-14 border border-white text-center rounded-md"
                      style={{
                        background:
                          "radial-gradient(160.47% 125.93% at 50% 51.85%, rgba(255, 255, 255, 0.28) 0%, rgba(0, 0, 0, 0.00) 100%)",
                      }}
                    >
                      <h1 className="text-white font-bold text-13">
                        {sRotation}
                      </h1>
                    </div>
                  </div>
                </div>
                <div>
                  <label htmlFor="rotationValue" className="sr-only">
                    Rotation Value
                  </label>
                  <input
                    id="rotationValue"
                    type="range"
                    value={sRotation}
                    onChange={debouncedOnChangeRotation}
                    min={0}
                    step={0.01}
                    max={5.0}
                    className="w-full h-1.5 rounded-lg appearance-none cursor-pointer bg-white/30 accent-white"
                  />
                </div>
              </div>
              <div className="p-3 border border-solid border-white/[0.07] bg-white/[0.09] rounded">
                <div className="flex items-center justify-between">
                  <div className="select-none">
                    <h1 className="text-white font-bold text-11 -mb-1 mt-1">
                      {locale.text_object_size}
                    </h1>
                    <h1 className="text-white/40 font-bold text-11">
                      {locale.text_size}
                    </h1>
                  </div>
                  <div className="flex items-center gap-2">
                    <div className="relative flex items-center justify-center">
                      <img src="images/icons/ellipse_5.svg" alt="ellipse_5" />
                      <IoMdResize className="absolute" />
                    </div>
                    <div
                      className="select-none py-1 px-2 w-14 border border-white text-center rounded-md"
                      style={{
                        background:
                          "radial-gradient(160.47% 125.93% at 50% 51.85%, rgba(255, 255, 255, 0.28) 0%, rgba(0, 0, 0, 0.00) 100%)",
                      }}
                    >
                      <h1 className="text-white font-bold text-13">{sSize}</h1>
                    </div>
                  </div>
                </div>
                <div>
                  <label htmlFor="sizeValue" className="sr-only">
                    Object Size
                  </label>
                  <input
                    id="sizeValue"
                    type="range"
                    value={sSize}
                    onChange={debouncedOnChangeSize}
                    min={0.1}
                    step={0.01}
                    max={5.0}
                    className="w-full h-1.5 rounded-lg appearance-none cursor-pointer bg-white/30 accent-white"
                  />
                </div>
              </div>
            </div>
          </div>
        </div>
        <div className="absolute bottom-0 right-0 select-none">
          <div className="flex items-center justify-end gap-2 mb-2">
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Delete</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_delete}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Ctrl</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_slow}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Shift</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_fast}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Enter</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_save}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Backspace</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_delete}
              </h1>
            </div>
          </div>
          <div className="flex items-center justify-end gap-2 mb-2">
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">CAPSLOCK</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_mouse}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">L-ALT</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_pos_rot_reset}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Arrow</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_pos_rot_move}
              </h1>
            </div>
          </div>
          <div className="flex items-center justify-end gap-2">
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Q & E</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_pos_z}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">Page Up/Down</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_rot_y}
              </h1>
            </div>
            <div className="flex items-center justify-center text-white/40 font-medium text-13">
              <h1 className="bg-white/[0.07] p-2 rounded-l">TAB</h1>
              <h1 className="bg-white/[0.09] p-2 rounded-r">
                {locale.text_movement_type}
              </h1>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};
