Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581469;
	b=1q38Zs4zm2cGqv43hk5Nt0UKAZ+qP6hVd6XBX68ZEP73ON0CU/tRc0YXpr96FYFP4w1+
	 jMDaYYb98yaFec1+ppMw5po5vyS+KsH4l5WbnfKPb1GG1SepZ9gIMeSOTPwrqqTWWpShu
	 f/6wlWQ2YMyAyn84ocWB2qfhh65d0jxrSndsJ1nZZ/5mykLMtEQZaLXAmxgL7m9K2pirL
	 PsQfhoa3D/MtE0jx6Mv+0JJ7dTcr/OjJSPCORQW8zonXEk9EZ0ckP8OooiomDEGjqdEE8
	 y6mY6kLeMgwWJUhmPa7PcWt9gnclsP8NS1GNfh1RP9AwnuBZAXaMRpFsMfyXXykkzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
	b=5Iviq8RlszD7dluFZgRqKAG6IkB/E4n1e9SEDFm+9D1kWcOu8S2Xy8TtQYEXUIZmAl6a
	 AP0AVCguatVi1IaGCbwUCdDV/McpmM86MBTc+VuHZ1NEAinMrfFSy9LKPFP3Due8th3f5
	 QMaxYPfXneFzpnfW5w65mZpeZUQVcp5E9IYIpEl/z3daT8MTeMwOAZ2UsCqR5mmaI5cns
	 /+5Z/NuG5+hcVBr2zaJxEFYT+s7EHBXZgsLJ7UVWSJBYoOI2cu1yBGtCxU2GjlF7Ba6UC
	 eLIO1aiE9J3h064VW4yVs5ZP75XI/4foedyCkfs3nvejHKyWsXHoYIS6OmsDOI4G/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVLrXZON;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0F9606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 18:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0F9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVLrXZON
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so3205502eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581468; x=1797186268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
        b=QVLrXZONXO4GNoGfikrG1UDskklDhRNB9H9tthVP2Pm68Q0tD3crsi2NGIiIhxIMtO
         N+B1ACWF7sgE0/Mt0BWDDc/wd+8KXH6YMWC1Y2RrDVb6wBT7BZdp/61nb+pOtKieEVNp
         8ziUlgLljGu2YR8BiGh/94xvvuqi9wkLTyOG5ltNAN42GAMruRTQNHEz8A0XhyP+PBSC
         zz16GXof+0bwTiuN49CGNcDLkx/nUAJehuOVbx6Ll/lytCDMUhZpp+LSRL05Awdk/e0Y
         lWDCYxOYLNyRdd9bPwfZ/iilOkH5ALSk67Gf1TE0qmbpXyTY6dvfBdXAY3wvxh/egBMO
         UtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581468; x=1797186268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dStcbhY+rumd3OvNKAll20rKoWFwQ08aAwWyl88q55Y=;
        b=V9/rJDcs+MVsE8NhkOIEXVbv+ip/2fR/qbGE6jE1PSK8xfeufdEH27EiapmIBTTmLv
         wcnLp3zkfQpO+We7Q+vbmgMh+hE51bzA+BqH8g8ox9htXy8CNBukXF3gAznCwR/hbLrh
         dRFoM3G2L+RmPs7CelwJauLriNse+5m8iwv4olkrzqlL9yVW+b8XdWDClg6vAenmI+Q2
         cda2AfK43IFnueEQhLJh1FwgXiTSwv3VkgYzs+OuTnkC2TFjGbqY6E59KG5bNTEVrPsV
         x9d/TDlN9xoO2QkT/O3FnOLrmSG9k2xYoGwBFLjq8P04c7uvhOHVOcb+ckH0hYuqOpjM
         2cDw==
X-Forwarded-Encrypted: i=1; AL+hErFzgRmg7iKZ8pWOr4sDcIMaCgpE/+1d9q17dAhN7APBX3JQVVoAK+oC1ExnYyDTnH46pigbMQBA4ag0Tiroo/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiYIP8bKTaO0QnExLH9B79XzL+7HbrqBkNxkdZXEP2dxXllB2y
	foaNNXbR8wGpS5/POr1VQCb1ysYKnmcsrcbvx7qtspXQD31K+3KYTqKY
X-Gm-Gg: AZFdTZdIqYmaKXwmy/MqaLDE/f0kcfiNLYEp3FvHUeUYsqjcBOQbUZG2qkVVSD+1duL
	wMZZBtPoeQMDAP2csXM/LltI3iicHCgwuFI+j00Mq2wTcKnRhTzMKWMTsgc0MD1lUAdVYLjuAW+
	2Q+vTJEg7xkbMEHrl7pHPfb7qQ1i1WkgYP4B9TOPrs/iF4HoVwkdHJke8Md+j1FIH9M1Heuy4fl
	+Z3ueKYTDQPyf83Dgmfb7MvRtr97v5gp9SJ5/uIgR/iCCNTKLJv9WkimloWGKdSu7fE28picpv1
	Pz6/eWO+GTGjiaiAEltdXKKIuniEVyO7IEpR3o4W/si2eYLcNENVEBmFaCLH4aCuEt127sL8sbn
	qW2O9dtx9m1Zu2xgnQZb+Xm+txUTdBAEZfy6aiB0dNZmxZwicHbyeOvDnnKdRvDVxSooBLve7DN
	kXINxKsabrrV99YQfkZE2XIeFgfyDyy3fkbex7URG+Uhb7Jul4KTYLgQHzF4RAOTpBYK0OUgQRs
	TYh2R7Mc7o29C9UnkOGjOIYU8F32Gh/jwc9eDJ8XPhr0CdznPcvRB0E/oZpOddqwKkas5STfWSX
	DlAV5H0AwNnkSG01GRzcjMylnpeGP06P7ORo07jeMqsWT4E=
X-Received: by 2002:a05:7300:f281:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38751fe26f1mr7595499eec.1.1796581468031;
        Sun, 06 Dec 2026 10:24:28 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:27 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 2/6] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun,  6 Dec 2026 23:53:00 +0530
Message-ID: <20261206182304.105150-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the device tree for the ASRock Rack B650D4U BMC, which is
based on the ASPEED AST2600 SoC.

Describe the BMC memory, SPI NOR flash layout, UART console,
GPIO line names, video framebuffer memory, I2C EEPROM, and MAC0
connected to an RTL8211F Ethernet PHY.

Use the EEPROM on I2C7 as the NVMEM provider for the MAC0 address.

Configure MAC0 to use the RTL8211F in RGMII-ID mode.

Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 135 ++++++++++++++++++
 2 files changed, 136 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index 6b68671f9379..b109491d5c8f 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -10,6 +10,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-ampere-mtmitchell.dtb \
 	aspeed-bmc-arm-stardragon4800-rep2.dtb \
 	aspeed-bmc-asrock-altrad8.dtb \
+	aspeed-bmc-asrock-b650d4u.dtb \
 	aspeed-bmc-asrock-e3c246d4i.dtb \
 	aspeed-bmc-asrock-e3c256d4i.dtb \
 	aspeed-bmc-asrock-paul-ipmi-card.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
new file mode 100644
index 000000000000..a4e384588a54
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
@@ -0,0 +1,135 @@
+// SPDX-License-Identifier: GPL-2.0
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+
+/ {
+	compatible = "asrock,b650d4u-bmc", "aspeed,ast2600";
+	model = "ASRock Rack B650D4U BMC";
+
+	aliases {
+		serial0 = &uart5;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		gfx_memory: framebuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x01000000>;
+		};
+	};
+};
+
+&fmc {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+
+		status = "okay";
+
+#include "openbmc-flash-layout-64.dtsi"
+	};
+};
+
+&gfx {
+	memory-region = <&gfx_memory>;
+
+	status = "okay";
+};
+
+&gpio0 {
+	gpio-line-names =
+		/* A0-A7 */	"","","","","","","","",
+		/* B0-B7 */	"","","","","","","","",
+		/* C0-C7 */	"","","","","","","","",
+		/* D0-D7 */	"","","","","","","","",
+		/* E0-E7 */	"","","","","","","","",
+		/* F0-F7 */	"","","","","","","","",
+		/* G0-G7 */	"","","","","","","","",
+		/* H0-H7 */	"","","","","","","","",
+		/* I0-I7 */	"","","","","","","","",
+		/* J0-J7 */	"","","","","","","","",
+		/* K0-K7 */	"","","","","","","","",
+		/* L0-L7 */	"","","","","","","","",
+		/* M0-M7 */	"","","","","","","","",
+		/* N0-N7 */	"","","","","","","","",
+		/* O0-O7 */	"","","","","","","","",
+		/* P0-P7 */	"button-reset-n","control-reset-n",
+		"button-power-n","control-power-n",
+		"button-nmi-n","control-nmi-n",
+		"","",
+		/* Q0-Q7 */	"","","","","","","","",
+		/* R0-R7 */	"","","","","","","","",
+		/* S0-S7 */	"","","","","","","","",
+		/* T0-T7 */	"","","","","","","","",
+		/* U0-U7 */	"","","","","","","","",
+		/* V0-V7 */	"","","","","","","","",
+		/* W0-W7 */	"","","","","","","","",
+		/* X0-X7 */	"","","","","","","","",
+		/* Y0-Y7 */	"","","","","","","","",
+		/* Z0-Z7 */	"","","","","","","","";
+};
+
+&i2c7 {
+	status = "okay";
+
+	eeprom@57 {
+		compatible = "atmel,24c128";
+		reg = <0x57>;
+		pagesize = <16>;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			eth0_macaddress: macaddress@3f80 {
+				reg = <0x3f80 6>;
+			};
+		};
+	};
+};
+
+&mac0 {
+	nvmem-cells = <&eth0_macaddress>;
+	nvmem-cell-names = "mac-address";
+	phy-handle = <&ethphy0>;
+	phy-mode = "rgmii-id";
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+&uart5 {
+	status = "okay";
+};
-- 
2.47.3

