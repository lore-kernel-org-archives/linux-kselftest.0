Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581462;
	b=4tcxqhxUDQ43DXlKzHgJ6VXl32atjL1XGRoxn/aNPSVKChedKmacnAWrH6gptxA4CFUV
	 NUeXELyJQO8Cnro+VkyyfgaBnJLE08wvCX8ymf22Y2VQkjtRtlO54hg1B3yCkwlZHd9R/
	 3c2ejlC+S1bCWaKiilnjQ7ulRzvhSVacelIlmWGlGJe0j2rCWT33VXsU846rl1LPXaMU5
	 L2ipNAI5pL/VOQWubIooz2UJSH0FUlNIJDns97TnXri3Aq0hQHmLxxbIvBnvjZ800Vbpj
	 8Sbse8LJ5uf/jZPKd5gRxK4/dxbOqZNM8xTdU+Kna+ddDv7eVIlrt4LXK4Nn08p80lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
	b=4K9AfoHyo820otsP0eLiWRMGDFHrlinDdXU0tZCHD2B4NuafiER8nHE0ifGp06/4TNhs
	 AwoKRra7PNKpL2kpWhQiDzBs/qN3f14zjtJ2gbPR31LeREq16nqSlWZYch+ApIM4Zij9Y
	 mI2/+nUILTAjNgIhn3e9ThW42VAw+KLh34RLsOuPnQ/pY4XGuUn0/fPbjPGphwAshpnci
	 MU68Igf5mQzCqzy3xeYZjH0Zc/DfKOZpjLa36hEI3YEvFIly9eI/QhQpn5lQXD5YeuKgj
	 T1hnBeuDd9/+ja/o5OLeUWAjsF8Iyc4eEN2gRsllZyI84wDvZOBXdD3tGDfWizEllRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62218606A324
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62218606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so3905398eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581461; x=1797186261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=zB2Q+XmEKe0VPECOND4Z8qdd/hgVZtiqG9iqOgMAp93m1qq2JbpOLWsyYQ56e7WKNq
         3F5ZDwmDTkb3uBwuR9QVJ6Tx6mNEbunziV4sEUZUpnJ8loVnpwKg7p/gFY8XwG52BPlJ
         EWHXSipAgesFnicTleLI2YxI51ujRNwVzVMxKTG6eEcIIgr/bbd1x9uRZLI7m7ggRKGv
         Wr8Du7HsZfqBKdNu3pxEI1xHWl9VgJjULRlJdAhc0nzFDxFGPo18dsJQWwvu7Lhon7Yf
         a72JqrR5X6Id6lFQP4Ew+e1jhMiBgdJAo5MFgM4mK5Ebzqn8lA91llQEDx4IM1yigNCf
         eoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581461; x=1797186261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=ePKDBNFngTPPJRytFcTABRcHWkYNIN/2WhFcrn9WFY/7fji1iCQA7eIIrFo19hU/yG
         OpZkXChVXRcjjzgqkki/e+FhwbdnvqqIDD+bLZXdFm12riHOZhDqBLxs8jZ2G4hDNIsk
         Nfc4THNwfKsttler6KQ0HTM90iVtdOpW7OcwrTTkdYkvffmp+htUb5F78NQqQz26rc9S
         5K9MQoJZK+EqfbAqtuVkUXl5XwcTnL2cbyA1FmIoCZ5iXUoFy/ZvBiHUxrgO8pzZWwPY
         qu6v0vHVfz12F8Sdw6WN1of8rGJM2Glt0pgW1UyajRgQdfqVbY5p3CbkviI54EjEXFFp
         Zc+A==
X-Forwarded-Encrypted: i=1; AL+hErGBKVxZjPBakWpwxwpC02iUyyz2CPB5v0qokbuNUb3S4QYM1HolVfeEN7sgi6Vedn6+5Upod1yfyRKyh9NMmsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2wCnSPL7eTH5E0YWbh5B2lAQkiWr5U9I/Q2Gz9sy36IeOWwHP
	csKRSLF/rtGt80xzj6wftKt2xBWYoJJfVt5jbe4+xawOicwiSOXUXkM1
X-Gm-Gg: AZFdTZeA/1IhgR+aVyVUSRhrlzIvKK7Z4Zh9yXEFMr0LGrlZsGLrAVTSb4QThO654ND
	mZSzJ/r3Qr6sv1sXby3IqiIBTx3kEy9t7ORl8ODgImaag7iHe1BWITEzA4yuXleLpqLj4irhH1g
	zMSh+hQryr4MvF7Vd6lkIGQa/iHeYpITqfF1Cq5ncy4ZN0OTal3kkgb4JwL3Ty9mtWlRUXFhPyb
	ltQ5RjBxUOnxCD2ykQdpYtWFeGj5z0syTqyqdTXMCilORJW/2uTFuukB7zFmOw70IFNRQjNURXX
	s+Q9ys/skY8LglnTbc9oi1oqcrUB0xFnzFGd5x1UXZEoes1o3vL6N7OELCb1YOtaAzf0EErr5aq
	5ZEhArYXU+OtSMSXxh3sy+L3jVZdlzEpWAdkP5Y4jS5T/L5a/7sgMh7MBJF4qD86al/J1enSJW0
	63Z8J+nBngbQWvC+p15mRSI8aqgjRIFKOogWuhmiu8qQ3kyzc96qdbshBP2AsybKm+xrn6z05v0
	4G9AAtRemynWFwvX61tXVwWKIeZv0Qt2ZyZzsA5BaHheYrHBMR5odyzxciHylpL/Ff8/3BNiGuU
	26Dpy5+k5DqxKRxVCj27DYkxASYXmrlsMREySnBWnkIq9Do=
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr8857530eec.23.1796581461450;
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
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
Subject: [RFC PATCH v1 1/6] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun,  6 Dec 2026 23:52:59 +0530
Message-ID: <20261206182304.105150-2-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..ab46a828f9af 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3

