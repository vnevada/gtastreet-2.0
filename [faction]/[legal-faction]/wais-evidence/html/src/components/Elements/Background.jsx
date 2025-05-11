import { useContext } from "react";
import { Context } from "../Context"

const Background = () => {
    const { Config } = useContext(Context);
    const Color = Config;

    return (
        <div className="backgorund">
            <img src="../../../public/images/fingers.png" />
            <svg width="953" height="1080" viewBox="0 0 953 1080" fill="none" xmlns="http://www.w3.org/2000/svg">
                <g clipPath="url(#clip0_9_4)">
                    <rect width="953" height="1080" fill="url(#paint0_linear_9_4)" fillOpacity="0.87"/>
                    <path d="M913.5 -374H1127L913.5 181H700L913.5 -374Z" fill="url(#paint1_linear_9_4)"/>
                    <path d="M814.5 -423H1028L814.5 132H601L814.5 -423Z" fill="url(#paint2_linear_9_4)"/>
                    <path d="M629 -275H800L629 166H458L629 -275Z" fill="url(#paint3_linear_9_4)"/>
                    <path d="M507.5 -374H721L507.5 181H294L507.5 -374Z" fill="url(#paint4_linear_9_4)"/>
                    <g filter="url(#filter0_f_9_4)">
                        <ellipse cx="770.494" cy="33.5" rx="224.506" ry="77.5" fill={Color.Theme.Primary}/>
                    </g>
                    <g filter="url(#filter1_f_9_4)">
                        <ellipse cx="561.506" cy="33.5" rx="224.506" ry="77.5" fill={Color.Theme.Secondary} />
                    </g>
                    <g opacity="0.15" filter="url(#filter2_f_9_4)">
                        <ellipse cx="872" cy="951.5" rx="589" ry="255.5" fill={Color.Theme.Primary}/>
                    </g>
                    <g opacity="0.15" filter="url(#filter3_f_9_4)">
                        <ellipse cx="666" cy="1163.5" rx="589" ry="255.5" fill={Color.Theme.Secondary} />
                    </g>
                    <g opacity="0.5" filter="url(#filter4_f_9_4)">
                        <ellipse cx="652.5" cy="1080" rx="121.5" ry="43" fill={Color.Theme.Secondary} />
                    </g>
                </g>
                <defs>
                    <filter id="filter0_f_9_4" x="342.187" y="-247.8" width="856.613" height="562.6" filterUnits="userSpaceOnUse" colorInterpolationFilters="sRGB">
                        <feFlood floodOpacity="0" result="BackgroundImageFix"/>
                        <feBlend mode="normal" in="SourceGraphic" in2="BackgroundImageFix" result="shape"/>
                        <feGaussianBlur stdDeviation="101.9" result="effect1_foregroundBlur_9_4"/>
                    </filter>
                    <filter id="filter1_f_9_4" x="133.2" y="-247.8" width="856.613" height="562.6" filterUnits="userSpaceOnUse" colorInterpolationFilters="sRGB">
                        <feFlood floodOpacity="0" result="BackgroundImageFix"/>
                        <feBlend mode="normal" in="SourceGraphic" in2="BackgroundImageFix" result="shape"/>
                        <feGaussianBlur stdDeviation="101.9" result="effect1_foregroundBlur_9_4"/>
                    </filter>
                    <filter id="filter2_f_9_4" x="79.2" y="492.2" width="1585.6" height="918.6" filterUnits="userSpaceOnUse" colorInterpolationFilters="sRGB">
                        <feFlood floodOpacity="0" result="BackgroundImageFix"/>
                        <feBlend mode="normal" in="SourceGraphic" in2="BackgroundImageFix" result="shape"/>
                        <feGaussianBlur stdDeviation="101.9" result="effect1_foregroundBlur_9_4"/>
                    </filter>
                    <filter id="filter3_f_9_4" x="-126.8" y="704.2" width="1585.6" height="918.6" filterUnits="userSpaceOnUse" colorInterpolationFilters="sRGB">
                        <feFlood floodOpacity="0" result="BackgroundImageFix"/>
                        <feBlend mode="normal" in="SourceGraphic" in2="BackgroundImageFix" result="shape"/>
                        <feGaussianBlur stdDeviation="101.9" result="effect1_foregroundBlur_9_4"/>
                    </filter>
                    <filter id="filter4_f_9_4" x="379" y="885" width="547" height="390" filterUnits="userSpaceOnUse" colorInterpolationFilters="sRGB">
                        <feFlood floodOpacity="0" result="BackgroundImageFix"/>
                        <feBlend mode="normal" in="SourceGraphic" in2="BackgroundImageFix" result="shape"/>
                        <feGaussianBlur stdDeviation="76" result="effect1_foregroundBlur_9_4"/>
                    </filter>
                    <clipPath id="clip0_9_4">
                        <rect width="953" height="1080" fill="white"/>
                    </clipPath>
                </defs>
            </svg>
        </div>
    )
}

export default Background;