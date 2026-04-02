const diseasesData = [
  {
    name: "Bacterial Blight",
    crop: "Rice,wheat",
    symptoms: ["drying leaf", "Streak on leaf blades", "Wilting leaves", "Water-soaked lesions on leaves"]
  },
  {
    name: "Blast",
    crop: "Rice,soyabean",
    symptoms: ["drying leaf", "dark spots on leaf", "Blast lesions"]
  },
  {
    name: "Sheath Blight",
    crop: "Rice,wheat",
    symptoms: ["Dark brown lesions", "Lesions expand and merge", "Reduced yield"]
  },
  {
    name: "Leaf Rust",
    crop: "Coffee ,wheat",
    symptoms: ["stunted growth", "Yellowing leaf","Reduced yield"]
  },
  {
    name: "Black Sigatoka",
    crop: "Banana",
    symptoms: ["yellowing leaf", "dark spots on leaf","drying leaf"]
  },
  {
    name: "Late Blight",
    crop: "tomato,potato",
    symptoms: ["White to gray mold", "Wilting leaves","Water-soaked lesions on leaves"]
  },
  {
    name: "Bacterial Wilt",
    crop: "pepper,eggplant",
    symptoms: ["dark sopts on leaf", "yellowing leaf","Wilting leaves","death of the plant"]
  },
  {
    name: "Downy Mildew",
    crop: "cabbage,cucumber",
    symptoms: ["yellowing leaf", "leaf curling","Reduced yield"]
  },
  {
    name: "Fusarium Wilt",
    crop: " Water-Melon ",
    symptoms: ["Stunted growth", "brown spots on leaf","yellowing leaf","Wilting leaves"]
  },
  {
    name: "Powdery Mildew",
    crop: "Mango",
    symptoms: ["White powdery patches", "yellowing leaf","reduced yield"]
  }
  
];

function addQuestionnaire(title, options) {
  const container = document.getElementById("questionnaires");
  const section = document.createElement("section");
  const label = document.createElement("label");
  const select = document.createElement("select");

  label.textContent = title;
  section.appendChild(label);

  const defaultOption = document.createElement("option");
  defaultOption.value = "";
  defaultOption.textContent = "Select";
  defaultOption.selected = true;
  select.appendChild(defaultOption);

  options.forEach(option => {
    const optionElement = document.createElement("option");
    optionElement.value = option;
    optionElement.textContent = option;
    select.appendChild(optionElement);
  });

  select.style.width = "200px";

  section.appendChild(select);
  container.appendChild(section);
}

function diagnose() {
  const selectedSymptoms = [];
  const questionnaires = document.querySelectorAll("select");

  questionnaires.forEach(select => {
    selectedSymptoms.push(select.value);
  });

  let matchingDisease = null;

  diseasesData.forEach(disease => {
    const cropMatch = disease.crop.includes(selectedSymptoms[0]);
    const symptomMatches = disease.symptoms.filter(symptom =>
      selectedSymptoms.slice(1).some(selectedSymptom => selectedSymptom === symptom)
    ).length;

    if (cropMatch && symptomMatches >= 2) {
      matchingDisease = disease;
      return;
    }
  });

  const results = document.getElementById("results");

  if (matchingDisease) {
    const diseaseLink = document.createElement("a");
    diseaseLink.textContent = matchingDisease.name;
    switch (matchingDisease.name) {
      case "Bacterial Blight":
        diseaseLink.href = "infodex0.html";
        break;
      case "Blast":
        diseaseLink.href = "infodex1.html";
        break;
        case "Sheath Blight":
          diseaseLink.href = "infodex2.html";
          break;
        case "Leaf Rust":
          diseaseLink.href = "infodex3.html";
          break;
          case "Black Sigatoka":
            diseaseLink.href = "infodex4.html";
            break;
          case "Late Blight":
            diseaseLink.href = "infodex5.html";
            break;
            case "Bacterial Wilt":
              diseaseLink.href = "infodex6.html";
              break;
            case "Downy Mildew":
              diseaseLink.href = "infodex7.html";
              break;
              case "Fusarium Wilt":
                diseaseLink.href = "infodex8.html";
                break;
              case "Powdery Mildew":
                diseaseLink.href = "infodex9.html";
                break;
      
      default:
        diseaseLink.href = "#";
        break;
    }

    results.innerHTML = "Possible disease: ";
    results.appendChild(diseaseLink);
  } else {
    results.textContent = "No matching disease found.";
  }
}
addQuestionnaire("Crop Type", ["Wheat", "Rice", "soyabean", "coffee", "watermelon", "mango", "Banana", "eggplant", "pepper", "tomato", "potato", "cabbage", "cucumber"]);
addQuestionnaire("Symptom 1", ["brown spots on leaf", "dark spots on leaf", "Streak on leaf blades"]);
addQuestionnaire("Symptom 2", ["yellowing leaf", "Water-soaked lesions on leaves", "Dark brown lesions", "Blast lesions"]);
addQuestionnaire("Symptom 3", ["reduced yield", "death of the plant", "drying leaf", "White to gray mold", "Stunted growth"]);
addQuestionnaire("Symptom 4", ["Wilting leaves", "White powdery patches", "leaf curling", "Lesions expand and merge"]);

document.getElementById("submit-btn").addEventListener("click", diagnose);