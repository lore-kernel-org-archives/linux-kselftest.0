Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581489;
	b=ZXA6jtZG3Lc+Jjmyfyc0hKKXwOx9xvCf3hE7fglsJb36/wJY4N+ljnOAWkz9UIKbA6Sz
	 qjYrvNxhBP63f0YZ+hVG7615v30jevsViWnyG/LZwFEU+J+sBrpqZbkV/B9wY8CUssG9s
	 j/w1mZ7nN1umeeLlTxDJWdPHdVwO+1/8Z++hUHLJrLhavvFKairYzLiVCckMMm8NEx5W7
	 bsLL6ePeWXy6OhTk8KZUoHuS7myBgLpfPFi+A4sS7VKtk8WPaK5vFDx/c58RfOqxytZus
	 sZ9PIjur64Hys2Ohrlqg/JJIw20spf4ykGR/YPpKngyrcHzuo3EhheTbsP7HtYc/aZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
	b=hlilB6oPasCk1gsd7La5C7wccl7cyU8OuQ7lGeuTUK0Rcvcv7jze0tLB0nztVRAdMPnq
	 4RDXo9b0Fv9Iaf/dh/CCl+4GDawrWW/3JVUzfS0W36NrE56gqTZs1e2WfeqMEt5mM8wKa
	 KCaK9TwuPYTff4JGJFj8T6HNhcdZIZdF1hf5ohKR9CXTYg2nV8f5omEt9Dgzs8yH+EgcV
	 7H5xcenjz67nsOpBsdRIOTHYj42yjBlpNj5BiQGBfyyvVLJS/ywlC/pbnX0CNpQaHP8hg
	 j+m00dnE5g6VETzmdetwE9rpvLNs40Rh/IldiKZcloTB7KVVsQ+cL56vRp6lOa2/PJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hv7leF/8";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C16F606A324
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 18:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C16F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hv7leF/8
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so3905635eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 10:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581488; x=1797186288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=hv7leF/8b3gR5/1PXIWl4VG88/P/OEUjSt5i9vpmJhiBqBYCOeW+60ESnYTqxO9tJY
         Q4ipSnFkRqZOKkMao0aZg6ri1b1Wv+zGVcc82iGGJ/ROqOEgJ3YR37jr/B4ZENIbJmJi
         MxHrCqJRtBTECub3ckBmcJG2ucH3b+0TXJ4Ab9ZwVidIyWM4Ht7Bv4pC4LMZEeG4bgWB
         vXsfVtNMYWcYrqiVyLO/GLcV6hgyG4lI79iwIgOu6fUGH/pRhta+CyqTTGARY6c5ai00
         BNdBIDiygpouGl42pS4dFk7D0Zd9pMP6uQzFvtkhhQPos/i1mZb3ZLl2Xu+LHBEppyM0
         kmvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581488; x=1797186288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=B1w8RvFiKVdzzsbd5uVcHcVHy9Horx9k4NJbjgPrL4Ig41iD8REjQ8XZcPckxQBryW
         Mfkwr4XCPUuOMr/JvpHaRbXgVYU4bEesAmvCRLWhYEO8vSwYpu/jKyWUALKG5SwQyw9Q
         EJKPJwHqiySdfkvyhQ0yQNRBWVg2c/n33eanDfNnHNWkGsETw0o72J7jcnZJsYjVmXgb
         MO42FK2jbBvBjnkz9wEqqrSAAPBDIP27k05w91l71OFgPGdPzNXbYEUPOCoRtPFzmaKx
         +TKG340Ht2lzcHI6h3r+PqXZ970e94f5x7rifMk5UG91Or03hgEuuQI+ia4U3mB5L4Vy
         6EXQ==
X-Forwarded-Encrypted: i=1; AL+hErExqO4f4poGh3AoKGgCkI/9mXzEc88hDiYut3aWOXxRKFp289RMQ7vP7V6lBM6MEoWgGqXsVL62DDtootqraqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXdETrkLtAD+p6sWAxvMDn4oX9ziLhVXVJdAuY8eiJC/M+F27f
	YLUgP2AjAPuHkmZNAgEPW0pJ68GsW8wslQemDFVDAAbZcMRWZOnL43xC
X-Gm-Gg: AZFdTZerJ9DYapdOTKc4U0Ce7PW0N/s7L2r3uVmXuGGONLzG6FXIk6fv4lIs74XMqRj
	PqYXwAmcOw7taCeZhXOi9T7778pHYAxBh9e1LawHzxIODab/ZurkVcYq3NDTMM3YJmIa+OGgjsS
	m97pN8vc29GK3F5gk2GhY90l4cbMtd+Wa/RgBhxQ01Lo4TgC7dzI/z+60QEbze2thP1E09vndO0
	S+gkTXjprOsSer+DccLCcwyoi19kd8y4siMSw9z/k/Q1oHQC6caDLnBYNv+tGfontGTk2grUn+i
	LvvPHtaKqMfz0iQQxYAIlPM/g6IsVm5OlWhjoXwjEpQqgtnIDTZ7PelN8h+fT2iN6zdlciji9Ql
	izKNmrFkdUiXRHhM96CbGvQwi62bFOCTZkIat0P/b3TxdWK1FhXu1UiW2PEeCFI0CgCPeBIyv6h
	5r7Pdmi0WRUXzYyyiTjS8Jc1EBlRxQWPX745VcaXWuQb52oYGsg7rs1Kv+yMApsEJ0V3G120Edf
	WtwISAFD6mtvyHLnJ8pT3hlzH64IzRk5Cylv6EQX++f9pfrBbWFiSsUpeJSAfuDs2dQ6Xd4MgIS
	lTOo8UKXuGNy9VtN7I73XQHdWwZ2bAN/YJobGiWqphNYzsk=
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr1663305eec.5.1796581488043;
        Sun, 06 Dec 2026 10:24:48 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:47 -0800 (PST)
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
Subject: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter test image
Date: Sun,  6 Dec 2026 23:53:03 +0530
Message-ID: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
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

Provide a minimal Cortex-M3 ELF source for the B650D4U SSP bring-up
test. Use the same vector, stack and observation addresses as the
driver validator.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../selftests/firmware/ast2600-ssp/counter.S  | 40 +++++++++++++++++++
 .../firmware/ast2600-ssp/counter.lds.S        | 18 +++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S

diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
new file mode 100644
index 000000000000..32f2fa8cbdd0
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+#ifndef SSP_RUN_ID
+#define SSP_RUN_ID 1
+#endif
+
+.syntax unified
+.cpu cortex-m3
+.thumb
+
+.section .vectors, "a", %progbits
+.word AST2600_SSP_STACK_TOP
+.word reset_handler
+.rept 14
+.word default_handler
+.endr
+
+.section .text, "ax", %progbits
+.global reset_handler
+.thumb_func
+reset_handler:
+	ldr	r0, =AST2600_SSP_COUNTER
+	movs	r1, #0
+	str	r1, [r0]
+	dmb	sy
+	ldr	r2, =AST2600_SSP_RUN_ID
+	ldr	r3, =SSP_RUN_ID
+	str	r3, [r2]
+	dmb	sy
+1:
+	adds	r1, #1
+	str	r1, [r0]
+	b	1b
+
+.thumb_func
+default_handler:
+	b	default_handler
+
+.ltorg
diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
new file mode 100644
index 000000000000..d6ecc6ccdfbb
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+ENTRY(reset_handler)
+
+PHDRS
+{
+	image PT_LOAD FLAGS(5);
+}
+
+SECTIONS
+{
+	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
+	.text : { *(.text) } :image
+
+	ASSERT(SIZEOF(.vectors) == 64, "invalid Cortex-M3 vector table")
+	ASSERT(. <= AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
+}
-- 
2.47.3

