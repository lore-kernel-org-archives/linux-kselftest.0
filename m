Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801455;
	b=Sj8hZ2hDSSFvFKfgM9D4XDyAvuolVuTzJCGTiQXcI+UA37pf0k9vYCnZhRFHk0r2BnM3
	 n88viJvNv/fXZhujPYjL77esQE421x1iSi61anEyhl+U1gaUXAdj8K/HTw5IadoSMnKQB
	 jSvZkC3NBmF1DALsdTLk2ajoOBeFASpCKYMP1d508PcnpBlH+LHdlZDnUAlSahqoAujY2
	 d467S0EQhrgEeMMI7RU5miLgxphLNPZbKDMsJHPSyzrvMqyGXVNtQek36ydnzQP7ieEGC
	 g1ePYivF5Pz9WJK5SHtJ11/w8F2uaIAL3UoOaMHrvgpL/yZ6Ui80h9Kn7lG3vLWQl2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p23IyHPcJbdUaHSD88jleGZze+VFHZyeKvijlMB3FKc=;
	b=yb3i0Y/hC90MJ8prJBwhG6vBHeVMP2vpM38ssW95rqCwHexI0dv/ixtybSD+qStoRuyi
	 MCZPwnSsNLH/J2ethpgiHKyg3uQ/ZMzFsXrXgb6av0voxTZW0/PEZoW0WRLiHMszAKDzR
	 LknqAWBH/V2U+DR0fD3/owJznWEg2YGIglpDV0eJfGUevOa4tx/gzdpREBBVPo54ZpX1/
	 seePzVOe3e4yCYy3N7OK6C8ljJPfc6jciB+NTS0iEYpMiCborTIiKFRrwDEZJwRLv+00K
	 pgZ2P0+zKIfK7B4hLNf5IywOyGMXCnga/A22K6LCakDGg3mqwCQWOZCtVdR4CyJ76Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPTMdFlV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D67606A31A
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aPTMdFlV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efdb556955so105513f8f.3
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801453; x=1798406253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p23IyHPcJbdUaHSD88jleGZze+VFHZyeKvijlMB3FKc=;
        b=aPTMdFlV1mkyeDftH5y/8jP4dGNnteoswh43gWZDCndeKN5Rx4zXbMvfOecz1+d193
         yDFKFVO9rSC0f+5TaBdVYyTCDZFjHHPhZZG+f8eo/LI1mW5W5l1dRrcnEXeO0qyi68sR
         apaRlrFQJqfgSx+rPocY+DgqIRJ7PHxkiDYTIgn2iGQSdFBlJpsLNo989/wo1ibziDq1
         6D2Pt3mGyh5lGOeWXSmJVrLrDkB01Z8vFvciba522O1QSqoUS03IYU0foMvv4JmJ/9R9
         23YfiPRwM1fWpXvpnzUFoOko6AaZ+QiDdqB+lReSTlMi+5/DJcUbfimPIRvL3rjpF0ZG
         WJXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801453; x=1798406253;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p23IyHPcJbdUaHSD88jleGZze+VFHZyeKvijlMB3FKc=;
        b=NWfNmDXOaKzcOyFA2REgshcp941tUOYun6fsWcYyBCGNrWhIpD9VE+KZOANxcW0r9D
         Jz0TUwRuFfNPEz+cvpNECdfimM8ahIULE6NNrsgy04Ch7EJOq3PYORTpf//izFuWiBs6
         GRhSLAR25tCOU5WFeISiVtzbFHF0W3NU91/IFZ/YvnoRRjHJhqfaIc496sdUYhR6t50W
         w1NDR59mqqti3kxWXgOsm+3bNynmrkWaMLZ52zVqrgR4wu2ROcSwgf4PJQgv/MAkVAdo
         Lp00WZj3iHJF3QVGFi1hd1fknaeO3VC4gR0rCPNr1DYuax1XJy2e5qhijCpxOUUaEQIR
         HUVQ==
X-Forwarded-Encrypted: i=1; AL+hErEV1/wbmtUgj8r/oZ1WE4gkMV/Snh7ZuLsm73QwBtlNNZIiRdNJKrMHqpB/RGVK4jIbmRFnvUnEh2dudlutxKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHft/FzkZXWDBuEKbX1VTTkjCvQ5VVxmqvQd/mcOqAeGiC3X6HE
	DhIax7YqlcgyUNhCxiLvaLc2sjyzaf62vvC+jq9ct2rv2kLc23FakG5J
X-Gm-Gg: AZFdTZcUuag6NUkUEsqi+rvLM8CmR8a+Bfe3YZXUvumyAYr65XfUq7pwhUXPct0wrgB
	u6RvUKK1Q1CzMd8NhxoXDhN1RlBxYSJ/zl/qR36l2bwTJO2zGnaliwbUIJHX54mJ3eIHY6n611Y
	d7CE/EVI/uxtR7to4IOEzS1MQW9a1tffzRq8ooxjdWUdy7O0ASX5EwNjwTr6+sDVK36aCoHos53
	XeLx0zVbHwFfFzKTLzPSEQOE024CkVHtCDjoBC+jko3p73X/O2psYiqtjh7loCRVmJ6LXNwpTjU
	K9dDTmTYP1Ur4MrG8DGQd1lSeN6WOiF05qJFPXauY+vY6F9z5pIGJ2SavlmmhmgFe+u8GMzkOsl
	VOYKkOfym1pswu3cA/TYUdeu3+I/hSpiPf9JFfELdkjS64aL63iy1bqIVAqRo4JqLvNwE92FQFM
	CZPrBDPHS5gxO6IN5Ofmm6OD7Y8pi6kjuo4ySppLboXK2HRn1GuGW8LPoK5sjLMkW093jeDjVPH
	+nhvtwbbYaJOwWd4FJOcXclIEiPWYTs/yYLi71J4HF5xfhd9EjQE77QLSbPlcuIjaTZ7P5lc3qq
	IAz0f8WsCip4widD1QXpfTwEFjEsplxPeN70M9TALCOexO50OiInu8I+Q6Uhi82+Kat0q7L/
X-Received: by 2002:a05:6000:2484:b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4eee1322f1cmr8257489f8f.12.1797801452943;
        Sun, 20 Dec 2026 13:17:32 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm10101689f8f.3.2026.12.20.13.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:17:31 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: kees@kernel.org,
	shuah@kernel.org
Cc: linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/exec: check the relocated AT_ENTRY in load_address
Date: Sun, 20 Dec 2026 22:16:37 +0100
Message-ID: <20261220211637.367431-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

load_address checks the alignment of the main image but does not
check the entry address advertised to userspace. An aligned load
bias alone cannot tell us whether AT_ENTRY includes that bias.

Read e_entry from /proc/self/exe and add the load bias obtained
from dl_iterate_phdr(). Compare that address with AT_ENTRY in
the existing dynamic and static PIE cases. This checks the exact
address, including for binaries loaded via an interpreter, without
assuming that the ELF entry is a pointer to executable code.

Skip the additional check if the executable cannot be opened for
reading.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Test sources: linux-next next-20261218 (1c7085b7b1c1)
Linux 6.18.58.1-microsoft-standard-WSL2 x86_64, GCC 13.3.0
Dynamic and static PIE, 4 KiB, 2 MiB and 16 MiB alignment.
Baseline 24/24, patched 30/30, no skips.
A local +1 mutation of AT_ENTRY failed in all six variants.

OpenAI Codex assisted with source review, drafting the regression
test, commit message and local validation scripts. The request was
to identify missing coverage and check for prior submissions.

diff --git a/tools/testing/selftests/exec/load_address.c b/tools/testing/selftests/exec/load_address.c
index 55fd3732f02947528680b169694e6d7266d73422..fe82d733ab96000c11470ac7cb5bd4272b981e58 100644
--- a/tools/testing/selftests/exec/load_address.c
+++ b/tools/testing/selftests/exec/load_address.c
@@ -6,6 +6,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <stdbool.h>
+#include <sys/auxv.h>
 #include "kselftest.h"
 
 struct Statistics {
@@ -47,6 +48,29 @@ int ExtractStatistics(struct dl_phdr_info *info, size_t size, void *data)
 	return 1;  // Terminate dl_iterate_phdr.
 }
 
+/* AT_ENTRY describes the main executable even when it has PT_INTERP. */
+static void check_entry(unsigned long load_bias)
+{
+	ElfW(Ehdr) ehdr;
+	unsigned long entry, expected;
+	FILE *exe;
+
+	exe = fopen("/proc/self/exe", "rb");
+	if (!exe) {
+		ksft_test_result_skip("Cannot open /proc/self/exe: %s\n", strerror(errno));
+		return;
+	}
+
+	if (fread(&ehdr, sizeof(ehdr), 1, exe) != 1)
+		ksft_exit_fail_msg("Failed to read ELF header\n");
+	fclose(exe);
+
+	entry = getauxval(AT_ENTRY);
+	expected = load_bias + ehdr.e_entry;
+	ksft_test_result(entry == expected, "AT_ENTRY=%#lx, expected %#lx\n",
+			 entry, expected);
+}
+
 int main(int argc, char **argv)
 {
 	struct Statistics extracted = { };
@@ -57,7 +81,7 @@ int main(int argc, char **argv)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(4);
+	ksft_set_plan(5);
 
 	/* Dump maps file for debugging reference. */
 	maps = fopen("/proc/self/maps", "r");
@@ -101,5 +125,6 @@ int main(int argc, char **argv)
 	ksft_test_result(misalign == 0, "Load Address is %saligned (%#llx)\n",
 			 misalign ? "MIS" : "", misalign);
 
+	check_entry(extracted.load_address);
 	ksft_finished();
 }
