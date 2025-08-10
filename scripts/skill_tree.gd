extends Control

var skills = {
    "skill1": {"unlocked": false, "description": "Increases attack speed by 10%"},
    "skill2": {"unlocked": false, "description": "Increases movement speed by 10%"},
    "skill3": {"unlocked": false, "description": "Increases health by 20"},
    "skill4": {"unlocked": false, "description": "Increases damage by 5"},
    "skill5": {"unlocked": false, "description": "Unlocks a new ability"},
    "skill6": {"unlocked": false, "description": "Increases critical strike chance by 5%"},
    "skill7": {"unlocked": false, "description": "Increases armor by 10"},
    "skill8": {"unlocked": false, "description": "Increases mana by 20"},
    "skill9": {"unlocked": false, "description": "Reduces cooldowns by 10%"}
}

func _ready():
    # Connect the buttons to the unlock_skill function
    for i in range(1, 10):
        var button = get_node("Panel/GridContainer/Skill" + str(i))
        button.pressed.connect(self.unlock_skill.bind("skill" + str(i)))

func unlock_skill(skill_name):
    if not skills[skill_name]["unlocked"]:
        skills[skill_name]["unlocked"] = true
        print("Unlocked skill: " + skill_name)
        apply_effects()

func apply_effects():
    print("Applying skill effects...")
    for skill_name in skills:
        if skills[skill_name]["unlocked"]:
            print("  - " + skills[skill_name]["description"])
