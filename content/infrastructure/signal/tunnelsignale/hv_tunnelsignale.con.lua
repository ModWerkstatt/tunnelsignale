function data()
return {
		availability = {
			yearFrom = 1978,
			yearTo = 0,
		},
		description = {
			attributes = {
				cost = { 20000, -1, },
				maintenanceCost = { 5000, -1, },
				noise = { 0, -1, },
				pollution = { 0, -1, },
			},
			name = _("tunnelsignale_name"),
			description = _("tunnelsignale_desc"),
			icon = "icons/tunnelsignale_icon_small@2x.tga",
			previewIcon = "icons/tunnelsignale_preview.tga",
		},
		menuCategory = {
			categories = {
				{
					category = "rail_signals",
					order = 3001,
				},
			},
		},
		soundConfig = {
			builderAudioRes = "::/gui/construction/sound/buildoze_construction_small.builder_audio",
			soundSet = {
				name = "",
			},
		},
		updateScript = {
			fileName = "hv_tunnelsignale.script@updateFn",
			params = {
			}
		},
		configureHudIconsScript = {
			fileName = "::/gui/construction/construction_desc_hud_icons.script@configureDepotHudIconsFn",
			params = {
				depotType = "RAIL",
			}
		},
		edgeObject = {
			snapToTrack = true,
		},
		params = {
            {
			    key = "mw_tunnel_type",
			    name = _("Type"),
			    values = { _("Hv"), _("Ks"), },
			    defaultIndex = 1,
			    tooltip = _("tooltip_type"),
                uiType = "Button",
				yearFrom = 1998,
                displayMode = "Horizontal",
                postConstructionModifiable = true,
		    },
            {
				key = "mw_tunnel_hv_main",
				name = _("Main_signal"),
				values = { _("Hp0"), _("Hp1"), _("Hp2"), },
				defaultIndex = 2,
			    tooltip = _("tooltip_hv_main"),
                displayMode = "Horizontal",
                postConstructionModifiable = true,
                checkEnabledScript = {
            	    fileName = "mw_signalkomponenten::/infrastructure/signal/mw_signalkomponenten/script/signal_construction.script@checkEnabledFn",
                    params = {
                        key = "mw_tunnel_type",
                        threshold = "==1",
                    },
                },
			},
            {
				key = "mw_tunnel_hv_pre",
				name = _("Pre_signal"),
				values = { _("without"), _("Vr0"), _("Vr1"), _("Vr2"), },
				defaultIndex = 1,
			    tooltip = _("tooltip_hv_pre"),
                displayMode = "Horizontal",
                postConstructionModifiable = true,
                checkEnabledScript = {
            	    fileName = "mw_signalkomponenten::/infrastructure/signal/mw_signalkomponenten/script/signal_construction.script@checkEnabledFn",
                    params = {
                        key = "mw_tunnel_type",
                        threshold = "==1",
                    },
                },
			},
            {
				key = "mw_tunnel_ks_optik",
				name = _("Main_optics"),
				values = { _("BkSig"), _("MASig"), _("VSig"), _("VSig Wiederholer"), },
				defaultIndex = 1,
			    tooltip = _("tooltip_ks_optik"),
                uiType = "ComboBox",
                postConstructionModifiable = true,
                checkEnabledScript = {
            	    fileName = "mw_signalkomponenten::/infrastructure/signal/mw_signalkomponenten/script/signal_construction.script@checkEnabledFn",
                    params = {
                        key = "mw_tunnel_type",
                        threshold = "==2",
                    },
                },
			},
            {
				key = "mw_tunnel_ks_light",
				name = _("Main_light"),
				values = { _("Hp0"), _("Ks1"), _("Ks1b"), _("Ks2"), },
				defaultIndex = 2,
			    tooltip = _("tooltip_ks_light"),
                postConstructionModifiable = true,
                checkEnabledScript = {
            	    fileName = "mw_signalkomponenten::/infrastructure/signal/mw_signalkomponenten/script/signal_construction.script@checkEnabledFn",
                    params = {
                        key = "mw_tunnel_type",
                        threshold = "==2",
                    },
                },
			},
			{
				key = "mw_tunnel_side",
				name = _("TrackPos"),
				values = { _("left"), _("right") },
				defaultIndex = 2,
                tooltip = _("tooltip_trackpos"),
                displayMode = "Horizontal",
                postConstructionModifiable = true,
                group = "generalParams",
			},
			{
				key = "mw_tunnel_waypoint",
				name = _("Waypoint"),
				values = { _("Yes"), _("No") },
				defaultIndex = 2,
                tooltip = _("tooltip_waypoint"),
                displayMode = "Horizontal",
                postConstructionModifiable = true,
                group = "generalParams",
                checkEnabledScript = {
            	    fileName = "mw_signalkomponenten::/infrastructure/signal/mw_signalkomponenten/script/signal_construction.script@checkEnabledFn",
                params = {
               	    key = "mw_tunnel_ks_optik",
                    threshold = "==4",
                },
                },
			},
			{
				key = "mw_tunnel_oneway",
				name = _("One-Way"),
				values = { _("Yes"), _("No") },
				defaultIndex = 2,
				tooltip = _("tooltip_oneway"),
                displayMode = "Horizontal",
                checkEnabledScript = {
                    fileName = "mw_signalkomponenten::/infrastructure/signal/mw_signalkomponenten/script/signal_construction.script@checkEnabledFn",
                    params = {
                   	    key = "mw_tunnel_waypoint",
                        threshold = "==2",
                        fallback = "Disabled",
                    },
                },
                group = "generalParams",
			},
            {
				key = "mw_tunnel_offset",
				name = _("Offset"),
				uiType = "Slider",
                values = { _("0m"), _("1m"), _("2m"), _("3m"), _("4m"), _("5m"), _("6m"), _("7m"), _("8m"), _("9m"), _("10m"), _("11m"), _("12m"), _("13m"), _("14m"), _("15m"), _("16m"), _("17m"), _("18m"), _("19m"), _("20m"), },
				defaultIndex = 9,
				tooltip = _("tooltip_offset"),
                postConstructionModifiable = true,
                group = "generalParams",
			},
		},
	}
end
