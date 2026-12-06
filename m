Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581495;
	b=JaBT213fcT0tt2fMYIaazm4uYRwOYbtXkn8Sg6bAEPTUi6TtPXdr1ugYu1Ax5J42c9zq
	 J9jWY1TN8xkf0gfrNT91fKRBI6iMDjTR1rYkm3pdus04syRkI161Zko2E4VSergS3ojz5
	 3TG1VWvco0rE0pUSvqJMtTyyHZXdvWxdiMk6bXsjKtUM/mHv2yTS+ZHyMFu/gcbKoQFu1
	 Xb+6QkBAnaHxfzqyD9YIF/J1hEuZP7jD2Iq07PcQfVguCLfxqzZ/v7wSRKwksmgu2mdqe
	 VAYnpUEYtvq7ekNGTf8Ag5CV6qXzFmCrFitZwOl9hB3zUu7ORd4itLwh/+gp3HIh/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
	b=x7yAeq7JezSVNcmRQGB/TpNnMAQRUbuI/JiUI7rLGMY/Qo0hIrSwSEz+jmFBvWr2Gkzv
	 6/tNPEeNhpS54oOOGEDFKRMb2/1my0X6nYI1T1SQKwEWKyq/AM7oy2mBQDv9iRBZis9GY
	 9X60TB4mOKTetX1MDLnjcyG3pfp5fqFAOi7cizVvVxFndTeVrivzlbkb/3nfGx/AuT8mr
	 niMOvpJSaNGwMg100/ydWGYDpnvQlOaHKyTxVkAmPmU2MNqxiFpXlelVvy6kLWVwZ9P+D
	 CPn4TWhUBxniqUeHVM2hLB9vwKudf/VhtFQ95AiahBOz4uzV3DNPETGWBVzYBIZ5GJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F56606A322
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 18:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNK5Y7hx
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so4693051eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581495; x=1797186295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=SNK5Y7hxpzg6dBAOgD3C/NU6LVZpbS34Rwr7fbnjs/f7OIOipBEKTS/8tal3Egit79
         TTiDTcifCQhiJYT7nUspKEzJBCWY7WNXrN6yID0Fy0eyp9Nif1iAADp0oNFpCX1cDLBN
         82CSd2TcUWb6Stc1p5TwwPVVQIMhoxOkFwve9fzqPxsh4g6azlVa+eRVJga6fflXC6Qj
         DBhGTpKEZTpXuIvfJD/gnofPtxwpvrYG/x0bclZStHPejR6BkyifovK/euZD7vPmKuVf
         5xJb3cpfd4Uj8y3ZoqS10zpZY5Ao7nzkwCWfI0kSGbJjLOW2sqyIDgrljT/JPcFPoVk7
         YoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581495; x=1797186295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b1qCBNpPrF96AVUvtYxlcpCaDnSRQF9zaJvf4DR4msg=;
        b=GXauc2T3pO9fRfexND5++ITVwSd4I7xucUDCTQ/8JITFwcOaOE9bBJtEZiSwubu3J0
         wUBjDcr3s4Nwx6X76bkKHNU7qGGcSIZse9EUByp3b9qZ8woNmaT/i3Ay91jSUellZI8v
         gbZLbRo5YJfaAq8exQU4NKHUDvZ4Z1ASHwL1K4lyz48HKsxPMngx0PY/PZLzNKpW1gSj
         7eIa591TWVNVSbqboJZOzUdLXMwUfbFtHm9VB1opxHOKQ265/jKWP+CguifxrzEIYOnn
         Oo6p/PotK244nwiKaFBc6jjvbDnrK76bBaMmnhgO0JKyQAte2/yvK4GklDaUsbKjSnoS
         RnTA==
X-Forwarded-Encrypted: i=1; AL+hErEYr9CzjdtZRdnxvvo1D3fWyt1gtqAbBWfbDh/dtRsWTcW4v/6LoVKG02ODkLM4VPo+JZdsXmoQ7IuyXubN1UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMKPZVcSyJ1SXAkUIaXm6pV7lfCivfH43vz/ZhEmQVFG2KvGHX
	NJv8A2d22oqrxk/Yquax4uFptntSRwefHUtLdsq9lvy7qNTtg5UAGvyi
X-Gm-Gg: AZFdTZeicmKpLVljOpM5NnIhLAQw9M9Z/OakgBGChWQviCjrtHNTbV6pO7/b1YRnG9I
	LRegC/3cl57HSI3qY3zdXs0fce2sbHWrwrjGjs6CVPsRLg9qowAKP7a9YNWMC2Do8rvYlmheJOk
	zL5YEyXZeGZhd16nT5cQMNCartLgPFXn6tLZP8ZZYAqqiGtSJO9jHzl4GySafEVXMzQwP/LYpMx
	iIBBbHLrITYdzKXTxfN1X5cH/d4gT0k4vzWps0MMrQsyy+6oo1eSEkTxw7ojh9mXBLZiRVKxdk7
	slxL6VWcLO9AL7EaBF4OcpINwouQtJQC+n7MrH1x/gwNvYenrfZCFtLU3ckL1XTFKJRDfNOttMZ
	vFClxlkdtg3yDCDzCy3oC/qYOjLZf16WJU8XT+osechIDKfceLs/7pd/5x13RiEwURMSbhD8xuv
	pymsI8QTPN2tLhdsuQVTb9uLpdMe+2HZRDp96lCRHxR2OLI0h7tdViTR4li4VAWpkQqGa1OWspl
	5nNSC5N+8VCxCApTcffFgI18jRPeKNdYYPN3tK62YoEOOvb+s3yO2buQroppwW4GXO8AQpVr0X+
	gK6mFt+nrPIMOOHSbhPpePJgVnJudJuzpj+DSMneo7qJEGA=
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr9425800eec.23.1796581494501;
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:54 -0800 (PST)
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
Subject: [RFC PATCH v1 6/6] ARM: dts: aspeed: Add opt-in B650D4U SSP lab DTB
Date: Sun,  6 Dec 2026 23:53:04 +0530
Message-ID: <20261206182304.105150-7-prasanth.padarthi10@gmail.com>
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

Add an explicitly built lab DTB with a dynamic, no-map SSP DDR
reservation. Keep the search window below the CMA ranges observed on
the B650D4U and let memblock select an available base.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../aspeed-bmc-asrock-b650d4u-ssp-lab.dts     | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts

diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
new file mode 100644
index 000000000000..c4f96953fa3f
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u-ssp-lab.dts
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "aspeed-bmc-asrock-b650d4u.dts"
+
+/ {
+	model = "ASRock Rack B650D4U BMC (SSP lab)";
+
+	reserved-memory {
+		ssp_memory: ssp-memory {
+			/*
+			 * SDK window size and alignment. Keep the allocation
+			 * below the live board's video and graphics CMA pools.
+			 */
+			size = <0x02000000>;
+			alignment = <0x01000000>;
+			alloc-ranges = <0x80000000 0x1c000000>;
+			no-map;
+		};
+	};
+
+	secondary-service-processor {
+		compatible = "aspeed,ast2600-ssp";
+		aspeed,scu = <&syscon>;
+		memory-region = <&ssp_memory>;
+	};
+};
-- 
2.47.3

