import React, { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";

export default function MediumBoxWithButton({
  title = "Script",
  buttonOpenLabel = "Open Box",
  buttonCloseLabel = "Close Box",
}) {
  const [open, setOpen] = useState(false);
  const [activeTab, setActiveTab] = useState("main");
  const [bringOption, setBringOption] = useState("log");
  const [foodOption, setFoodOption] = useState("carrot");
  const [tpOption, setTpOption] = useState("missingChildren");
  const [speed, setSpeed] = useState(1);
  const [fullBright, setFullBright] = useState(false);

  const bringOptions = [
    { value: "log", label: "Bring log (no need to carry in inventory)" },
    { value: "coal", label: "Bring coal" },
    { value: "fuel", label: "Bring fuel items for campfire" },
    { value: "food", label: "Bring food" },
  ];

  const foodOptions = [
    { value: "carrot", label: "Carrot" },
    { value: "grape", label: "Grape" },
    { value: "chill", label: "Chill" },
    { value: "morse", label: "Morse" },
    { value: "cookedMorse", label: "Cooked Morse" },
    { value: "steak", label: "Steak" },
    { value: "cookedSteak", label: "Cooked Steak" },
  ];

  const tpOptions = [
    { value: "missingChildren", label: "TP to Missing Children" },
    { value: "camp", label: "TP to Camp" },
    { value: "chest", label: "TP to Chest (Select)" },
  ];

  return (
    <div className="min-h-screen flex items-center justify-center bg-gray-50 p-6">
      <div className="w-full max-w-md">
        <header className="mb-6 text-center">
          <h1 className="text-2xl font-semibold text-gray-900">{title}</h1>
        </header>

        <div className="flex justify-center mb-4">
          <button
            onClick={() => setOpen((s) => !s)}
            className="px-4 py-2 rounded-2xl bg-indigo-600 hover:bg-indigo-700 active:scale-95 transition-transform text-white shadow-md"
          >
            {open ? buttonCloseLabel : buttonOpenLabel}
          </button>
        </div>

        <AnimatePresence>
          {open && (
            <motion.section
              initial={{ opacity: 0, y: -10 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: 8 }}
              transition={{ duration: 0.18 }}
              className="border rounded-2xl p-5 shadow-lg bg-white"
            >
              <div className="flex border-b mb-4">
                <button onClick={() => setActiveTab("main")} className={`flex-1 py-2 ${activeTab === "main" ? "border-b-2 border-indigo-600 text-indigo-600" : "text-gray-500"}`}>Main</button>
                <button onClick={() => setActiveTab("bringItems")} className={`flex-1 py-2 ${activeTab === "bringItems" ? "border-b-2 border-indigo-600 text-indigo-600" : "text-gray-500"}`}>Bring Items</button>
                <button onClick={() => setActiveTab("tp")} className={`flex-1 py-2 ${activeTab === "tp" ? "border-b-2 border-indigo-600 text-indigo-600" : "text-gray-500"}`}>TP</button>
                <button onClick={() => setActiveTab("misc")} className={`flex-1 py-2 ${activeTab === "misc" ? "border-b-2 border-indigo-600 text-indigo-600" : "text-gray-500"}`}>Misc</button>
              </div>

              {activeTab === "main" && (
                <div>
                  <h2 className="text-lg font-medium mb-3">Main Content</h2>
                  <p className="text-sm text-gray-600">You can add your own script content here.</p>
                </div>
              )}

              {activeTab === "bringItems" && (
                <div>
                  <h2 className="text-lg font-medium mb-3">Bring Items</h2>
                  <select
                    value={bringOption}
                    onChange={(e) => setBringOption(e.target.value)}
                    className="w-full p-2 border rounded-lg mb-4"
                  >
                    {bringOptions.map((opt) => (
                      <option key={opt.value} value={opt.value}>{opt.label}</option>
                    ))}
                  </select>

                  {bringOption === "food" && (
                    <div>
                      <label className="block text-sm font-medium mb-1">Select food type:</label>
                      <select
                        value={foodOption}
                        onChange={(e) => setFoodOption(e.target.value)}
                        className="w-full p-2 border rounded-lg mb-4"
                      >
                        {foodOptions.map((opt) => (
                          <option key={opt.value} value={opt.value}>{opt.label}</option>
                        ))}
                      </select>
                      <p className="text-sm text-gray-500">You selected: {foodOptions.find(o => o.value === foodOption)?.label}</p>
                    </div>
                  )}

                  <p className="text-sm text-gray-500 mt-2">You selected: {bringOptions.find(o => o.value === bringOption)?.label}</p>
                </div>
              )}

              {activeTab === "tp" && (
                <div>
                  <h2 className="text-lg font-medium mb-3">TP (Teleport)</h2>
                  <select
                    value={tpOption}
                    onChange={(e) => setTpOption(e.target.value)}
                    className="w-full p-2 border rounded-lg mb-4"
                  >
                    {tpOptions.map((opt) => (
                      <option key={opt.value} value={opt.value}>{opt.label}</option>
                    ))}
                  </select>
                  <p className="text-sm text-gray-500">You selected: {tpOptions.find(o => o.value === tpOption)?.label}</p>
                </div>
              )}

              {activeTab === "misc" && (
                <div>
                  <h2 className="text-lg font-medium mb-3">Misc</h2>
                  <div className="mb-4">
                    <label className="block text-sm font-medium mb-1">Speed Hack:</label>
                    <input type="range" min="1" max="10" step="0.5" value={speed} onChange={(e) => setSpeed(e.target.value)} className="w-full" />
                    <p className="text-sm text-gray-500">Speed: {speed}x</p>
                  </div>
                  <div className="mb-2">
                    <label className="inline-flex items-center">
                      <input type="checkbox" className="mr-2" />
                      Noclip
                    </label>
                  </div>
                  <div className="mb-2">
                    <label className="inline-flex items-center">
                      <input type="checkbox" className="mr-2" />
                      Infinite Jump
                    </label>
                  </div>
                  <div>
                    <label className="inline-flex items-center">
                      <input type="checkbox" checked={fullBright} onChange={() => setFullBright(!fullBright)} className="mr-2" />
                      Full Bright
                    </label>
                  </div>
                </div>
              )}

              <div className="mt-4 text-right">
                <button onClick={() => setOpen(false)} className="px-3 py-2 rounded-lg text-sm bg-gray-100 hover:bg-gray-200">Close</button>
              </div>
            </motion.section>
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}
