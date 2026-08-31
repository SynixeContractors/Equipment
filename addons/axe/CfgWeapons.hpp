class CfgWeapons {
    class CBA_MiscItem_ItemInfo;
    class ACE_ItemCore;

    class ITEM(axe): ACE_ItemCore {
        author = "McDiod";
        displayName = CSTRING(Name);
        descriptionShort = CSTRING(Description);
        model = "\A3\Structures_F\Items\Tools\Axe_F.p3d";
        picture = QPATHTOF(ui\item_axe_ca.paa);
        ACE_isTool = 1;
        synixe_axe = 1;
        synixe_axe_scale = 2;
        synixe_axe_prop = "Land_Axe_F";
        synixe_axe_position[] = {{0.1, 0.1, -0.45}, {{1.7,-0.6,0.4}, {1, 0.2, 0.4}}};
        scope = 2;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 32;
        };
    };

    class ITEM(chainsaw_green): ACE_ItemCore {
        author = "Synixe Contractors";
        displayName = "Chainsaw (Green)";
        descriptionShort = "A chainsaw for cutting down trees.";
        model = "\lxrf\props_rf\Wrecks\chainsaw_rf.p3d";
        picture = QPATHTOF(ui\item_chainsaw_green_ca.paa);
        ACE_isTool = 1;
        synixe_axe = 1;
        synixe_axe_scale = 6;
        synixe_axe_prop = "Land_Chainsaw_green_RF";
        synixe_axe_position[] = {{0, 0, 0}, {{-1, 0.1, 1}, {-1, 0, 1}}};
        scope = 2;
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 180;
        };
    };
    class ITEM(chainsaw_orange): ITEM(chainsaw_green) {
        displayName = "Chainsaw (Orange)";
        synixe_axe_prop = "Land_Chainsaw_RF";
        picture = QPATHTOF(ui\item_chainsaw_orange_ca.paa);
    };
};
