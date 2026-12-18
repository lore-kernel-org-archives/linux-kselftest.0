Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596907;
	b=HE0IM/OV9O3VZvMWbfskpUrl0VJJRHb7boT3yKKiQIkpo8UCHSYiXnud7K3I4EYCpets
	 X7oTpB11eJlcG/Qcq2dZ9yzMmSFbNv8f2PS6xXVVBs7yTZCY6tEWcRR6vx/seKXmiCFnT
	 sd7eZRcln6fHMTkf5ufEDp3OLWWXJT8m4AR1PoQAwzaHhfyHyShxzGFiWseEBx7gOfSPH
	 ZWW//6ZkQE5fU5BTWNjwWRFLoMV/xnfhaSN2FuWRcxZern0XAS1DZsq1smVYHVUFih20L
	 MKDXgps4LFbmhs+WlAoEw0B9sRGqw2ZUY3KuLVAA9Y6WDKTIyXfgKSMecy82WjjB7KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596907;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=8hX3KTQnTiHdFKWsDbK3H1yzm+o9Fc2ju3VNbNC1EUs=;
	b=n++spm8jTw5imz/l1u3D3FTxzbOJtPm/he6T1B0MIgbyUCz1OYQ9Ub1CD//zV0mi7R+8
	 TYPr6Ll7pPxf4RNI7I7iU17Lo7cddleRJH8CS6iEkUyRX4z4gNH4mgJWx45qyVYWSsT3e
	 zxoi7V3ZYneGHMIhHyJc2oszRuohaKx720qr0yiaMM4Lq3FtzjEHa69O1+Y7rFZKOqjUG
	 4xrTPgUIfRm90YXR2z+ZXGUi96at7/Gmg33PmkATujrzkMV21EW5FCWLmTgb8WetoLN3S
	 W0lWWvRx5PVv7aS6QQQjUA5PUuToOIiitf4EFNTUG7mFqpR95y2bd8f+FWmjNf1rC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D61EA606A33D;
	Fri, 18 Dec 2026 12:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61EA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8BxbdDmJiVrI_cpAA--.9499S3;
	Fri, 18 Dec 2026 20:28:22 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxlMzhJiVrEMg+AA--.30559S3;
	Fri, 18 Dec 2026 20:28:20 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Shuah Khan <shuah@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/4] selftests: lib.mk: Add CLANG_TARGET_FLAGS_loongarch mapping
Date: Fri, 18 Dec 2026 20:28:14 +0800
Message-ID: <20261218122817.1652-2-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261218122817.1652-1-yangtiezhu@loongson.cn>
References: <20261218122817.1652-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxlMzhJiVrEMg+AA--.30559S3
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW7XrWUKw4kJw1rtr1fXF1rXwc_yoW8JryDpa
	n7WFyDKr4rZr1rtw1DG34Fgr4FvF1xAF4xZr17trWkC3y8Ar1xXr9FkF1UXa17W348JrZ0
	vF97Grn8uF4DCacCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q6rW5McIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUcCD7UUUUU

When building selftests for LoongArch with LLVM=1 (such as vDSO where
Makefile.arch sets ARCH=loongarch), lib.mk fails because there is no
CLANG_TARGET_FLAGS_loongarch definition:

  $ cd tools/testing/selftests/vDSO
  $ make LLVM=1
  ../lib.mk:33: *** Specify CROSS_COMPILE or add '--target=' option to lib.mk.  Stop.

Add the missing CLANG_TARGET_FLAGS_loongarch := loongarch64-linux-gnu
mapping for LLVM builds.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/testing/selftests/lib.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 506cb26510e4..75d0942182ab 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -13,6 +13,7 @@ CLANG_TARGET_FLAGS_arm          := arm-linux-gnueabi
 CLANG_TARGET_FLAGS_arm64        := aarch64-linux-gnu
 CLANG_TARGET_FLAGS_hexagon      := hexagon-linux-musl
 CLANG_TARGET_FLAGS_i386         := i386-linux-gnu
+CLANG_TARGET_FLAGS_loongarch    := loongarch64-linux-gnu
 CLANG_TARGET_FLAGS_m68k         := m68k-linux-gnu
 CLANG_TARGET_FLAGS_mips         := mipsel-linux-gnu
 CLANG_TARGET_FLAGS_powerpc      := powerpc64le-linux-gnu
-- 
2.42.0

