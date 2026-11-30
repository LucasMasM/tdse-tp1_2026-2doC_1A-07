{
  "graph": {
    "cells": [
      {
        "position": {
          "x": 0,
          "y": 0
        },
        "size": {
          "height": 10,
          "width": 10
        },
        "type": "Statechart",
        "id": "00ffb6d1-d225-4bc0-8b73-7df9987f57b7",
        "attrs": {
          "name": {
            "text": "Sensor Statechart Export Export"
          },
          "specification": {
            "text": "@EventDriven\r\n@SuperSteps(no)\r\n\r\ninterface:\r\n    in event EV_BTN_HOLD\r\n    in event EV_BTN_FREE\r\n    out event EV_SYS_ON\r\n    out event EV_SYS_OFF\r\n\r\ninternal:\r\n    var tick: integer = 0"
          }
        },
        "z": 1
      },
      {
        "position": {
          "x": -154,
          "y": -125
        },
        "size": {
          "height": 61,
          "width": 102
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_UP",
            "fontSize": 11
          },
          "specification": {
            "text": "entry / raise EV_SYS_OFF"
          }
        },
        "id": "a9b7dcd7-a471-4627-8347-18abe38d2eea",
        "z": 2
      },
      {
        "position": {
          "x": 138,
          "y": -125
        },
        "size": {
          "height": 60,
          "width": 96
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_FALL",
            "fontSize": 11
          }
        },
        "id": "5a20e008-0b40-4293-8f3f-d8e89a79451c",
        "z": 3,
        "embeds": [
          "1c448990-1b7c-40f9-92d0-a65e572eeec9"
        ]
      },
      {
        "position": {
          "x": -148,
          "y": 60
        },
        "size": {
          "height": 60,
          "width": 96
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_RISE",
            "fontSize": 11
          }
        },
        "id": "56d70fd7-5cbf-4d47-bd62-83eaca376b43",
        "z": 5,
        "embeds": [
          "ab9f3b7d-6018-4edb-bdfc-961499513d8a"
        ]
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "a9b7dcd7-a471-4627-8347-18abe38d2eea"
        },
        "target": {
          "id": "5a20e008-0b40-4293-8f3f-d8e89a79451c",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "6.667%",
              "dy": "25%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_HOLD / tick = 0"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "f9adeef0-5209-4376-96c0-447257e1e1a8",
        "z": 9,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "5a20e008-0b40-4293-8f3f-d8e89a79451c"
        },
        "target": {
          "id": "a9b7dcd7-a471-4627-8347-18abe38d2eea",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "98.333%",
              "dy": "68.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_FREE / tick = 0"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "b01e151e-9135-4df8-a5ed-faa386588989",
        "z": 10,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "56d70fd7-5cbf-4d47-bd62-83eaca376b43"
        },
        "target": {
          "id": "a9b7dcd7-a471-4627-8347-18abe38d2eea",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "53.333%",
              "dy": "100%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_FREE [tick >= 50]"
              }
            },
            "position": {
              "distance": 0.53206451477543,
              "offset": -67.00000610351563,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "2"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "0e2bfc40-0c4d-415c-8544-74b54007783e",
        "z": 14,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "position": {
          "x": 139,
          "y": 57
        },
        "size": {
          "height": 60,
          "width": 97
        },
        "type": "State",
        "attrs": {
          "name": {
            "text": "ST_BTN_DOWN",
            "fontSize": 11
          },
          "specification": {
            "text": "entry / raise EV_SYS_ON"
          }
        },
        "id": "996919cf-e5cb-4415-90ee-4b388a51d43a",
        "z": 16
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "56d70fd7-5cbf-4d47-bd62-83eaca376b43"
        },
        "target": {
          "id": "996919cf-e5cb-4415-90ee-4b388a51d43a",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "6.667%",
              "dy": "40%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_HOLD / tick = 0"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "ced92b3e-e03c-4ede-b495-492fe8ca3a82",
        "z": 17,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "996919cf-e5cb-4415-90ee-4b388a51d43a"
        },
        "target": {
          "id": "56d70fd7-5cbf-4d47-bd62-83eaca376b43",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "91.667%",
              "dy": "73.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_FREE / tick = 0"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "4bac94b7-e589-4ae3-bb0a-61edb147c7b2",
        "z": 17,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "5a20e008-0b40-4293-8f3f-d8e89a79451c"
        },
        "target": {
          "id": "996919cf-e5cb-4415-90ee-4b388a51d43a",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "50.515%",
              "dy": "18.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_HOLD [tick >= 50]"
              }
            },
            "position": {
              "distance": 0.4918032786885246,
              "offset": -70,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "2"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "40faf2e2-a8ce-447d-a521-4011cae1999b",
        "z": 18,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "position": {
          "x": -233,
          "y": -98
        },
        "size": {
          "height": 18,
          "width": 18
        },
        "type": "Entry",
        "entryKind": "Initial",
        "attrs": {},
        "id": "4841920c-43e1-4e89-8fa6-874adf3ab71d",
        "z": 19,
        "embeds": [
          "7d43b91e-187d-40af-9043-0eb46fdc7bfb"
        ]
      },
      {
        "type": "NodeLabel",
        "label": true,
        "size": {
          "width": 15,
          "height": 15
        },
        "position": {
          "x": -233,
          "y": -83
        },
        "attrs": {
          "label": {
            "refX": "50%",
            "textAnchor": "middle",
            "refY": "50%",
            "textVerticalAnchor": "middle"
          }
        },
        "id": "7d43b91e-187d-40af-9043-0eb46fdc7bfb",
        "z": 20,
        "parent": "4841920c-43e1-4e89-8fa6-874adf3ab71d"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "4841920c-43e1-4e89-8fa6-874adf3ab71d"
        },
        "target": {
          "id": "a9b7dcd7-a471-4627-8347-18abe38d2eea",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "6.667%",
              "dy": "58.333%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {},
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "1"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "a0b58351-1e62-466f-9d97-bbb8fae7e0d1",
        "z": 21,
        "router": {
          "name": "orthogonal"
        },
        "vertices": []
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "5a20e008-0b40-4293-8f3f-d8e89a79451c"
        },
        "target": {
          "id": "5a20e008-0b40-4293-8f3f-d8e89a79451c",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "86.458%",
              "dy": "10%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_HOLD [tick < 50] / tick++"
              }
            },
            "position": {}
          },
          {
            "attrs": {
              "label": {
                "text": "3"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "1c448990-1b7c-40f9-92d0-a65e572eeec9",
        "z": 22,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "5a20e008-0b40-4293-8f3f-d8e89a79451c"
      },
      {
        "type": "Transition",
        "attrs": {},
        "source": {
          "id": "56d70fd7-5cbf-4d47-bd62-83eaca376b43"
        },
        "target": {
          "id": "56d70fd7-5cbf-4d47-bd62-83eaca376b43",
          "anchor": {
            "name": "topLeft",
            "args": {
              "dx": "94.792%",
              "dy": "95%",
              "rotate": true
            }
          },
          "priority": true
        },
        "connector": {
          "name": "rounded"
        },
        "labels": [
          {
            "attrs": {
              "text": {
                "text": "EV_BTN_FREE [tick < 50] / tick++"
              }
            },
            "position": {
              "distance": 0.26992065562396045,
              "offset": 12.7569698046479,
              "angle": 0
            }
          },
          {
            "attrs": {
              "label": {
                "text": "3"
              }
            }
          },
          {
            "attrs": {}
          },
          {
            "attrs": {}
          }
        ],
        "id": "ab9f3b7d-6018-4edb-bdfc-961499513d8a",
        "z": 23,
        "router": {
          "name": "orthogonal"
        },
        "vertices": [],
        "parent": "56d70fd7-5cbf-4d47-bd62-83eaca376b43"
      }
    ]
  },
  "genModel": {
    "generator": {
      "type": "create::c",
      "features": {
        "Outlet": {
          "targetProject": "",
          "targetFolder": "",
          "libraryTargetFolder": "",
          "skipLibraryFiles": "",
          "apiTargetFolder": ""
        },
        "LicenseHeader": {
          "licenseText": ""
        },
        "FunctionInlining": {
          "inlineReactions": false,
          "inlineEntryActions": false,
          "inlineExitActions": false,
          "inlineEnterSequences": false,
          "inlineExitSequences": false,
          "inlineChoices": false,
          "inlineEnterRegion": false,
          "inlineExitRegion": false,
          "inlineEntries": false
        },
        "OutEventAPI": {
          "observables": false,
          "getters": false
        },
        "IdentifierSettings": {
          "moduleName": "SensorStatechart",
          "statemachinePrefix": "sensorStatechart",
          "separator": "_",
          "headerFilenameExtension": "h",
          "sourceFilenameExtension": "c"
        },
        "Tracing": {
          "enterState": false,
          "exitState": false,
          "generic": false
        },
        "Includes": {
          "useRelativePaths": false,
          "generateAllSpecifiedIncludes": false
        },
        "GeneratorOptions": {
          "userAllocatedQueue": false,
          "metaSource": false
        },
        "GeneralFeatures": {
          "timerService": false,
          "timerServiceTimeType": ""
        },
        "Debug": {
          "dumpSexec": false
        }
      }
    }
  }
}