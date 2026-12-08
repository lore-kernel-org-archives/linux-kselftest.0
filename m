Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757191;
	b=jkCMsQSzil9x0zXy+TBKxcTSg4J8eH6W5Wi9TZ0RfZwZq9OqCM440kYXg+9nrOZyj9X/
	 Bytiz/VFfj94yvjBmrS5nUSFJVSn2etw/MfH6I4E9uQsnKIfQ1XxVZ9V/TkioE4FxHAgg
	 jQp9HTqeIrV59jdEHJyqKl7+jLSwAU3hOINTA943gR3yRn/urNI7hWKhKHH4SOrAoEVXw
	 6G6D+mV6lJo3faptboST+OKkO6uvEaEIVyPDpTHxGLolFexrqrRRNv2zEg5XCAG21dP6h
	 h2njamIsoX7g2jLFgP1EeCgU+9fhDWmYVocTX9PLEkeCTT3VxMLySgYGExhjQjAGwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
	b=eYgi63ipgiGFaE5MMDptiu1IawdT+AM7zKN4occzaiByHkKKJsP/hJ3dCld3DyC0X9lq
	 vO7l1gZebeynA4N2RuVZKRDVJvHICd2iMuyWpMsl/jE3bvtaOoCp9wJu4CHeyfMgloDlE
	 Av7+HMyPahTYLFVU9pnfkWqk2JvQRq9760OoW754hRxpPkObTMZlmuUhOC9RjB0vRfqEA
	 w5/NhMwAeGDwTPUr7SDlu470trpNSKSQiP74pZgBdeQRMg6kxHKRl1rBqakEkjpJsKHlD
	 0lVq96+ymZoI4YG53DR8cchIbGb+FXUDTK2oz7uA9ylu80Du0wP89gKG8axeDE5Q3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii9yvQQ+;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D60606A682
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 19:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D60606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii9yvQQ+
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679aeeddc6bso192729d50.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 11:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757190; x=1797361990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
        b=ii9yvQQ+qVSKWJ4EfXXDXIAZmzfeXPZlTLC92/rdwW/8WDWJ+tRr/Dte9E0KHFIS/M
         CzxwBp7ZQRbd+kpoEM0wkSda9jAEiP/IY66r9Zr6u8lhz0GBnrA5orCtMlylQbwJkV9x
         9T6aXWQxvDnXVK0a1Jv0L9vjmbsEdjiu80RYJtkQV0c7BF0hR2QXYRx2t3N2WvqRUlQy
         Q+f3p2Afb4/xwVX0bRaMxV6nATLYwU9EkgsF6b3qDWwS4923aKE/o6uPYcAgJdMSu3xV
         uUg5gOOj9eVxlfHqDqcyVDy6rZSasLAu38ZjyuyjGfHWAzgrd3AeqJDBQttMtj3n7qxp
         aSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757190; x=1797361990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GpBEKcRxRSPQ4GjUKAh2SVeZQQwFrGnZADmcsMttsG4=;
        b=Ww1dRF7RdeqiXrqo+jJBe1w55s7UxLXIykiyRsLudAL+t0XggHfd8MfrWunjgt0kka
         GwIVZPK8ZrLEQLOrd2I7r3DPVbfaCIa674ZRwf278T0XRDwl8xz8aIbvLf7j0STJUvHF
         DFGXeZGhwaL0mt+nYtZDmnT+PQvUdJJ/ErtFD9iBFhul1b3xOu1BxZzSIKhsllFyLjFc
         n5ZhpRq2stK04qcJAR84daCdPwZodaaxPM7H0KiRWYQHwg/htizhp9JtPaMuGJkkO4Vq
         8FPYpJaPiaXOdD4ZXPzcEX/rB/+/1TmXLRl6Pe6CDi5bxTY7RXrCCSPz9a0QRh4/drD5
         khCg==
X-Forwarded-Encrypted: i=1; AL+hErGsEZ035xiniNuPNsKhbl+BUeyxgUG3+km19CYfqIXiuwWVD1v67P5oqI+558d0aOll0wZPfE3i9VGr6LUql1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpUL/KFa84BtAtQ2TKmMSvdL7zbGMxqvXIlt6hkUOn4cI0Yrsu
	PAepwYJ5EKYwuSo1fevCNgtr5sJdSJbemJ5wi2O1ZwBr6koUy9hpzHQKuO7mfN4+
X-Gm-Gg: AZFdTZcPU546abBS+1q729e5mfR5b9za2CgkHubbYPZ1dt+s4Cnvkd4gHRIXIPFb7Nf
	BATSgFMlsPQxnVuerGhAu8GocJ8KoUsmocdC+R9xeDCLETdCuykBHkfO1zTrFrdGJX1QpSG7m0Q
	rDUlX6/gFJFvfo9arj8RVYrcsxU7WiKerRfQtkNY1RqKH91L/Enwch0DexXENlzWb6TSps6pzLZ
	ASby1OTp296cRJYaO4tVrnz1wHW6nE881rjDpjW3m/zg9p2GzzZIU6jXutx69D4y9J9eXGpOygX
	pfzd2RYW0yJpPWBhkl7YcXrcECir5b5Z8h3H9nka4IFx9L2XLhMYbvjcMPohzKqfc/8zQtozg6O
	GkwLR31mpUncUGULmfT1E6HWGVHee9N8IwrXPW5vnNH9+Q6/V1GUycXKuLs7nFJpM1bMcUW4iDj
	Ev5lHjKUX7RpJPwUIbsuxowdlzTg6wxRLM8YAW6ENQExW2pgZTiUOGaqgqBnXuNI6ap2grh2tQ0
	HclkY7PuIaNlqqZ9X5AI44+06tHw3eg0863rzm7Xh9uwBg08prSh9W3XpMKbwArTczAv7RtTtZ/
	g9UKW52WrPir
X-Received: by 2002:a05:690e:118b:b0:67d:a224:6c0c with SMTP id 956f58d0204a3-6802d94573dmr30529d50.12.1796757189953;
        Tue, 08 Dec 2026 11:13:09 -0800 (PST)
Received: from localhost ([2600:1700:9630:9b0::47])
        by smtp.gmail.com with UTF8SMTPSA id 956f58d0204a3-6802cac6b3asm225742d50.8.2026.12.08.11.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:13:09 -0800 (PST)
From: Amy Yau <ilovecashyau@gmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-kselftest@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: devices: probe: Add Raspberry Pi CM4 board file
Date: Tue,  8 Dec 2026 14:12:24 -0500
Message-ID: <20261208191224.1499-1-ilovecashyau@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Add a board topology file for Raspberry Pi Compute Module 4 (BCM2711)
to test PCIe controller and NVMe device discovery in devices/probe.

Signed-off-by: Amy Yau <ilovecashyau@gmail.com>
---
 .../devices/probe/boards/raspberrypi,4-compute-module.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml

diff --git a/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml b/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml
new file mode 100644
index 000000000000..5cf01503502e
--- /dev/null
+++ b/tools/testing/selftests/devices/probe/boards/raspberrypi,4-compute-module.yaml
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0
+- type: pci-controller
+  dt-mmio: 7d500000
+  devices:
+    - path: "00.0/00.0"
+      name: nvme
-- 
2.47.3

