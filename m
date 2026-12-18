Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596908;
	b=viLRNOs1cagITPt5HSVjZAioGeuTQ5izRcEvVfZlTK6sZEV4yBh9VcyYuuMYeWL6UE2X
	 8ADRWoLeF7SAZiKBByB44HHy6hB5eOv1sisumRfAP/iDQUjz9Q1TI2HyYC34QGyzmNPVy
	 0GdG1mHH01Z6H8DS6y+q4KthfDJpj9Dth/V3o6JhIO68CXahgnsyn3or9tkooL37V3gPG
	 XdaZY8fNLuaVcIH41CBXx4Z97Ee/YUXUFLHGgqJLT4IekE1+W6hAOu+c77tnOFj3UvgIb
	 W/DShWgNwm4f1zQTwY/1wSfgmDwqSY47B49U0WjGFOTTrNtsb6F0Lpl4MnzUdIWeYNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596908;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=bFI58pyvhwrLHrUceYFCq+YUyNeAKBBRwNxFid8aIBA=;
	b=bsFYzQOJ+MzgeeOIPvCraxCfIGvDMf2UKaeqW/KYiNk1A2S/VixJcxf9xLtJrLo8iMgB
	 6iX0YDToSxmMKuSsmYTNOhTrMPXeETci7pmXWfPQah9gCWrRVnYK8kFr63qKRGn8NPXe1
	 8i8BB8QtrnOty8rBgL6j7wEICs6b8jFF7ArQqZyxtxl/SbeDKvV/BCNjKqZLf4lxwFyM8
	 qR+OwgasRn+3ynTaFX0hEM0nDrNRlT8MFHP/xoLbK7uYAlEWRp6zWCV2KGZep/CzbZZZS
	 eINvHeLnpEvSP6fiuIYLi8g0Selb0kCNaOYxsKWSSDJGBJcH7OojoYkZnACIi4D2lEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C7C0A606A33F;
	Fri, 18 Dec 2026 12:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7C0A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxjdLmJiVrIfcpAA--.8816S3;
	Fri, 18 Dec 2026 20:28:22 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAxlMzhJiVrEMg+AA--.30559S4;
	Fri, 18 Dec 2026 20:28:21 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Shuah Khan <shuah@kernel.org>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 2/4] selftests: lib.mk: Keep host target triple for native builds
Date: Fri, 18 Dec 2026 20:28:15 +0800
Message-ID: <20261218122817.1652-3-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJAxlMzhJiVrEMg+AA--.30559S4
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxAF1UWFy7Xr13tF18CF15GFX_yoW5Aw1fpa
	yxG3s0yF18KrWrtFn7Z3Z0vr4FyFn7Ga1kur4rJrZru348Jwn7tFZFkFy2qFW3Ga18ZrZa
	9a4xKF1Uuws8J3cCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r126r13M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E87Iv
	67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU2Z2-UUUUU

When building selftests with LLVM=1, lib.mk assumes a native host build
only when $(ARCH) is empty, falling back to hardcoded *-linux-gnu target
triples in CLANG_TARGET_FLAGS_$(ARCH) otherwise.

However, $(ARCH) is often populated during native builds, for instance,
via $(HOSTARCH) when including tools/scripts/Makefile.arch (as in vDSO),
via $(SUBARCH) when invoked from the top-level Makefile, or when passed
explicitly as $(uname -m).

On musl-based systems such as Alpine Linux on x86_64 (where the native
triple is x86_64-alpine-linux-musl), overriding the target triple with
--target=x86_64-linux-gnu generates a non-existent glibc dynamic linker
path, causing runtime execution to fail even though the binary exists.

Determine whether the build is native by checking if $(ARCH) is empty
or matches $(SUBARCH), $(HOSTARCH), or $(uname -m), and keep the host
compiler's default target triple in those cases.

Before:

  $ make -C tools/testing/selftests/vDSO LLVM=1
  $ ls tools/testing/selftests/vDSO/vdso_test_gettimeofday
  tools/testing/selftests/vDSO/vdso_test_gettimeofday
  $ ./tools/testing/selftests/vDSO/vdso_test_gettimeofday
  sh: ./tools/testing/selftests/vDSO/vdso_test_gettimeofday: not found
  $ readelf -l tools/testing/selftests/vDSO/vdso_test_gettimeofday | grep interpreter
        [Requesting program interpreter: /lib64/ld-linux-x86-64.so.2]

After:

  $ make -C tools/testing/selftests/vDSO LLVM=1
  $ ls tools/testing/selftests/vDSO/vdso_test_gettimeofday
  tools/testing/selftests/vDSO/vdso_test_gettimeofday
  $ ./tools/testing/selftests/vDSO/vdso_test_gettimeofday
  The time is 1797569938.285755
  $ readelf -l tools/testing/selftests/vDSO/vdso_test_gettimeofday | grep interpreter
        [Requesting program interpreter: /lib/ld-musl-x86_64.so.1]

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 tools/testing/selftests/lib.mk | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 75d0942182ab..a603222571a0 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -22,8 +22,19 @@ CLANG_TARGET_FLAGS_s390         := s390x-linux-gnu
 CLANG_TARGET_FLAGS_x86          := x86_64-linux-gnu
 CLANG_TARGET_FLAGS_x86_64       := x86_64-linux-gnu
 
-# Default to host architecture if ARCH is not explicitly given.
+# Determine if this is a native host build rather than a cross-compile.
+IS_NATIVE_BUILD :=
 ifeq ($(ARCH),)
+IS_NATIVE_BUILD := 1
+else ifeq ($(ARCH),$(SUBARCH))
+IS_NATIVE_BUILD := 1
+else ifeq ($(ARCH),$(HOSTARCH))
+IS_NATIVE_BUILD := 1
+else ifeq ($(ARCH),$(shell uname -m))
+IS_NATIVE_BUILD := 1
+endif
+
+ifeq ($(IS_NATIVE_BUILD),1)
 CLANG_TARGET_FLAGS := $(shell $(CLANG) -print-target-triple)
 else
 CLANG_TARGET_FLAGS := $(CLANG_TARGET_FLAGS_$(ARCH))
-- 
2.42.0

