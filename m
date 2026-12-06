Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581475;
	b=aotsfpNxcpKJOqRXhTyO45CF99wO2gIw/ZxDecUKKRZYCb6dhXlyLjDbsetmjgxNJtE2
	 zhZrTaoGOxgT0tuvjVyXuHV7oWpwiy6uaKwwxR0y3EdkNddWpq9wqVeT5FONmWStE5+SS
	 8Q691sdAxNAgYSrycO2LGMmxNoJ31OYLHxGMy289lDbT+VPaJpL69xglb6Y9wNZD4IeRw
	 pZ2gERykE9GCL4HPm2ysYAny3vqygb0VsjSiXU47lq5HkVKULKS9h9AsNbCej2ufiS510
	 roKjSn9jal/jVTXrVxi12QXSMfhar4rAFuWJhTs1Pv3mcXBgIH/j4mIzp8Bf2NoT6cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
	b=1X0Z1vl7m6pjnCQydAM3JqEitVEEfqQhN8zwzZXfEwGz+uM4W0rfh59Pp4FYW0GS5vE+
	 w5Wea7b04BPZV5Snenrf61cU/iLzpbV4kNXQHF5eaKtLyaICpbIpqZKucJbZv6cVo5SPK
	 N9D7Rc4HFU0Ecjp+Kn7iwaIhmnQk5YNXecxFD/1ltomz61kRSMNPLRQ5GQaaDL4rIbRAP
	 4eRTJHcAY59vdP4aDh6dVkSVkqqSzQqeApIBVEnYq+4u9LFfXzQW+CyP2iyTLOkU1+PCr
	 VmZ1cKRXsb7nEmsj+m89nrpC+dwtBv/5HleczJ1dFp+kuxlhrxUmvOZNxqOsWGjuecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D02606A31F
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 18:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so2055282eec.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581475; x=1797186275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=y8gjdCuqN5OpCePIqxyRtFvuI5RzYWrgrC4hm6HSyXm/iphUu2eki1pkGAXg67Mns4
         lqYnAuzPxxrH/1EngJjPQ/tA7jy/lyaIK5N1NalYnkdPYrpMduGtFh6QozJj0QUyio9C
         l+v4a7kiM8lTJbL2bSjwT60pbHcC7Pq9NnYR/UAqOtp6WWaWoByP/t9tZZb+1JQoUoXM
         qvEdWbbwsRiuMLb06Djd7PCUvV3Vgv9aE1rIlFwUCo5HP3OKjqA128A2BDbNtOBzvR1h
         gX6twzT/qDwvp1yB1coCR7FYZeghKbVeal+DQE3lecfkCY/XIxDDhR0NYWLa4Xe2M/k0
         +wQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581475; x=1797186275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=1X7VPbxlSi1tR5RXNf8gSzGXVPVmFTC5FduaSL7VjUjQbt9fCVKcUfjGNBzp7FVUcC
         keMOTwulwLlzN8dqdkNzd6V34V11HvcUwOmf9nwD4mo90LYtNlO3AEvmUm2fb99l/G/k
         IVk7QFq4xyi9XLdkzS759mkWpzsCKd/Wx84ZH9eDfsCoti9BN5ZMKp1Ml7K9118xniYe
         CVc3brekOo8sQmvBM7cu7E83Fdf3kufrfN6Yj3ZXGcdpqdT46M9rPyNdlWpebAlvb5HK
         NCIqPfZ4KyxSeliGPZlWQESINayIGtBPOp2L9ju3uiO4h8r2xI4opvtw7VySjJFVfpxa
         CJDw==
X-Forwarded-Encrypted: i=1; AL+hErH5rvnzBnpyidVslkg2o4lJw2OTRCLFpkA4cj5ZlOivSJ3VErD1lg5AR2XuDL8YAPUQRSs1GibxZKeaEGJXJrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6HNpLlC35LDVXM5Q01XxH4PfaV7brEwKw0PHFTT0aEkL4sw17
	kAvx+3s776+2GL2WBL0mLXK05MPTT/BmmWuBN4IyVm6YMJ5W7Z9faDmj
X-Gm-Gg: AZFdTZfPt7vhxJNI3AMN2xZ4kwgQusEAGEmDmfda3f0lSpuoCAKbZiCnA1YxlWZ8oxj
	Qr+Mcn6uVAIz4hxPOO3IoCfBLvlcyYK8DSlZ/8S+ObZR8TsMwnwZ7MOv4XC05EcD8hr9RZiy1hV
	dL9onxnPebwV/7CpJyZTelY6yFp6ZajERYr9hrjPashPmHehnYosM1hsclGl7L0njZtMkcRRI1y
	z7wKSE9eddFN31e/bU/jc7p1QZV+lvWV6cYVBxROjwmpfIvhYMlX/BF5idcX4vrTIXEQY7N6VM/
	c6Ne4IO8/F1GfdfL6Er1cftBKy/sohwRTmNOjHJti1drDJRoFRkDcG2a6biXP/rLug3kXaPo+Ck
	zABhXwY0oVAW18GcYY4aZYEilff9IWihoI3bii4DzveqlwcJFQ27XCkdA54IOHlpcw50mhEDPwP
	FaI6PdOyT+J+Ju2i1Gd9W/jf1b38ty/Vnc8HY+YObPiMLiReVx3JlDJU7VQJCDQ5kidenPZKp0I
	stlH2nkaBF0XTocKnKS92QoWIr9aBdklo0E/p8E0MM9a2LQOOzrkcLrrokVrPsUNLHVjOiXrCEP
	4CaZtVeQFatiA8e3++ir4eWmSkc1R44pqM2WhNqFUKVAy/8=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr11233378eec.23.1796581474617;
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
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
Subject: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Sun,  6 Dec 2026 23:53:01 +0530
Message-ID: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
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

Describe the SCU and reserved DDR resources required by the AST2600
Secondary Service Processor. Keep the lab firmware layout and window
size policy out of the binding.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..abc9496f022e
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
+  system control unit controls the core and configures its DDR window.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. The DDR
+      base must be aligned to 1 MiB.
+
+required:
+  - compatible
+  - aspeed,scu
+  - memory-region
+
+additionalProperties: false
-- 
2.47.3

