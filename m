Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890004;
	b=BgBgBdg+QZjKLlE252KWxzoydMKjflQUvs6FJxYoX1m24f+IK+POPy/rSsuH+Chy3lQZ
	 7X0FMGVUZKpHB/o5R9NRzmh90sx6/GFEYLuJyqJ1S0ftSPofPEFrCAAB4EKegAdwMpoy+
	 NAcHARmNZyI9yx/zazTgRaGZz4n9CKREDTXh1MQKEgxQEdQXcX9CGDOmJvQqG9z7QBc18
	 qo4Z9BRKDas2I+5Gq1PvZm42tIkcUH6PNEbwzKsMJqv0S2Pn19EJh+IM9RbHgaTwEI9/Y
	 nzfOC19xElm7xiRyCK0DAzb+Vf9fVlxi36G8i0YnDHKblTqawm92SFqemeVDN8fKjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DrLdmlSAGEmpbro5OkfTBZkc8mck3+FuGMhIk77/Hs0=;
	b=L0SdR6IJT+HqWwjpUZE1NPnAQsSweRa38zr3ImhUk9rFS4XkRUFc4QfKqRch4Kz8bhL+
	 5CKyhs8VyFu79iZ62lFn2MzgemvF7xYMX15g7t+5OlokJ1ACTel+Zqwdd2Dn2LlA3NbuM
	 bTx9BSVjYJyJ4ezB8lz6AESRScDTM1DuRAWY7QfGm9djI/LcvsAq1zk2fE+/fqeEpzNgj
	 e8eKuG7mBUiVtKJbc+X+Yyr/GBGQtIJe+DpkByLWb+YZ+a00eRPyIp6p94OywQZfdoJg0
	 MCxHDCCxQZ8KoaLM/cWcvUmIt9z7X0uRTMdKYBwUP6GutImXOZu5Wmoqlbtxufjwzjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DLlCyU8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7F6606A695
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 21:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7F6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DLlCyU8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so1849365e9.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 13:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890003; x=1798494803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrLdmlSAGEmpbro5OkfTBZkc8mck3+FuGMhIk77/Hs0=;
        b=0DLlCyU85MyLOybbsADQzmtDC4pg2lSg7UZc4uXcubImQaq4q1nH2n8bngMoAi4a+N
         QuQAR75cvkM1xDXy/qGAaB3nXPMIb1G+8tntlIlgLbdRjz1buyXJ3Txdhpy1syEQZs72
         +ZEw8BW1zlQHmxQmfMry84qW6vs9PXWFKlycxJcq4UH3lxyci6eW8qEIogQRkzQYYUdm
         chabSBOQ9ur3lAdqagTaybayKJ6T/hVIeZzbEl3RxtUHV24tD/u6MKNiUuCAzJV45gdD
         wz4Un68decbw8F2ZdUvdzJXqHDNbKlHmOUYVaDFA650HqyhnFIcDEKspreAE7v4Xdgn0
         ElIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890003; x=1798494803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrLdmlSAGEmpbro5OkfTBZkc8mck3+FuGMhIk77/Hs0=;
        b=ebZo1j+DhS+WLnFibLeS/55qrZ0dvkxSvHejKnds+UnvpBHyDuSvaUS74ZCGi60R7t
         8vH8mk+dQdJSx7ubCoJbfpzqacuNngZtm/NBOHkpm8WBwT7gBCmgCOpOygAWLCU0LciA
         2+ttAZ2OtRWuK7xet+8m/rCTdboAgfLzCTCj4ddhw1+nHxFobPayVAGqPSQ4+aWFW/RE
         rFg7zgrqkSA+1a0q8aLU5NrctN+ljrPKWfPZ3VgrmE1FcrOeEYtoFgGP1oJDkzcooxPd
         qQYZtgLD5N1yuuna/P9TCuOFAfrHqlyM5Y+kwwmacYa/prJU+w3dzbGdMdKtoAdDBMiP
         2j/w==
X-Forwarded-Encrypted: i=1; AL+hErGXmTHmUuNgRVifibAT4Ma9hvciaCvdzdAzJ04UMmDGbB3BfTH25nfA7hAcTDJe7s21QUbx5EiuOOed5Wj6nLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGJEunTMQAfScvkWTCCKE7m0UCJyqqshW3rl6B+u9nXOedHVUD
	MAVtMLYeQ+11F+5ZovOFZvf4u7nFHbI0ac/goERKR4U/dzaPGJQ619Tm
X-Gm-Gg: AZFdTZdYaD1xb6UIoDpAzCUQMwFJNSxyYWltgi71V5X0vKu2hfSogsHGbVJsj8/4Zu+
	WA+C1+L/rwaZZpBG7JLjo9RkayDpvyRQJhR75jhzYWOe206S7hMxMpE36LNHLSxqxDHUg/RbcXa
	fJnLpsdFrkFuZSDU/RfKg3tJxeG1h5BGglLiX0bugniOwM301GhwnmgU3kWgxsFK3aaVimbgKX+
	qumZCnhZcRpcKKF4XO8BAj3vbSLDOrELVVTJh/Lp1j9bt2pkU2JWVMFPuTYcjdAW7WDOzU1DrMO
	oG6jcSIpVDb7Ien/NktkVWmHCNUqmyck1F3FfOf7MZCwGshRh0StSAiyrWYsqSL/3zp8nWZETQg
	4AHRNy2vjDoB8gh1MP+SYGxPRFGABRdtSa5sAq/XVc6gYar910LWu6nLfhkSzoRaEHwNhwrJdcj
	aEPSZ8ccN0Ku7PRfa+XNCkzcYR4Dr2UTBySJCRCvMMYfUDIRISJmAZioQ/m4IfLsIitK2JtQpr7
	pSLH6zTsL1TRPs0SauGS3y9acOwUD8osfnXOy0s4ojFpl8y/6jBSV73aj+pRV7r654OdNZnZwSn
	lqJ8e4jEdFGP6oDgCypyTpewxPwFluVZvwTa6m3Ww4TQ+8SFjrivr4khioAXB/VNkXwBpatKQJL
	zgi1yRnpCIdd2ov1s9A==
X-Received: by 2002:a05:600d:2:b0:4bd:cbbf:ef26 with SMTP id 5b1f17b1804b1-4bdcf8b1e9emr1611795e9.25.1797890002808;
        Mon, 21 Dec 2026 13:53:22 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm149024775e9.5.2026.12.21.13.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:53:22 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: kees@kernel.org,
	shuah@kernel.org
Cc: linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2] selftests/exec: check the relocated AT_ENTRY in load_address
Date: Mon, 21 Dec 2026 22:53:07 +0100
Message-ID: <20261221215307.784304-1-nenkov2004@gmail.com>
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
reading. If the ELF header cannot be read, report a test error so
that all five planned results are accounted for.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Changes in v2:
- Close the executable after fread() and use ksft_test_result_error()
  on a short read. This reports test 5 and still exits with failure.
  Thanks to Sashiko for pointing out the incomplete TAP plan.

v1: https://lore.kernel.org/linux-kselftest/20261220211637.367431-1-nenkov2004@gmail.com/
Review: https://lore.kernel.org/linux-mm/sashiko-outbox-283333@kernel.org/

Tested on x86-64 with the sources from next-20261218 (1c7085b7b1c1).
Dynamic and static PIE with 4 KiB, 2 MiB and 16 MiB alignment passed
24/24 checks before the patch and 30/30 with v2.

Separate test builds used linker wrappers to simulate a short file
and a read error. Both cases produced four passes, one error and
exit status 1 in all six variants. Denying access to /proc/self/exe
skipped the check. Altering AT_ENTRY by one made the check fail.

 tools/testing/selftests/exec/load_address.c | 31 ++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/exec/load_address.c b/tools/testing/selftests/exec/load_address.c
index 55fd3732f02947528680b169694e6d7266d73422..0464c9e529acf57d04886a71983cda7cbed91aa4 100644
--- a/tools/testing/selftests/exec/load_address.c
+++ b/tools/testing/selftests/exec/load_address.c
@@ -6,6 +6,7 @@
 #include <stdio.h>
 #include <stdlib.h>
 #include <stdbool.h>
+#include <sys/auxv.h>
 #include "kselftest.h"
 
 struct Statistics {
@@ -47,6 +48,33 @@ int ExtractStatistics(struct dl_phdr_info *info, size_t size, void *data)
 	return 1;  // Terminate dl_iterate_phdr.
 }
 
+/* AT_ENTRY describes the main executable even when it has PT_INTERP. */
+static void check_entry(unsigned long load_bias)
+{
+	ElfW(Ehdr) ehdr;
+	unsigned long entry, expected;
+	size_t nread;
+	FILE *exe;
+
+	exe = fopen("/proc/self/exe", "rb");
+	if (!exe) {
+		ksft_test_result_skip("Cannot open /proc/self/exe: %s\n", strerror(errno));
+		return;
+	}
+
+	nread = fread(&ehdr, sizeof(ehdr), 1, exe);
+	fclose(exe);
+	if (nread != 1) {
+		ksft_test_result_error("Failed to read ELF header from /proc/self/exe\n");
+		return;
+	}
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
@@ -57,7 +85,7 @@ int main(int argc, char **argv)
 	int ret;
 
 	ksft_print_header();
-	ksft_set_plan(4);
+	ksft_set_plan(5);
 
 	/* Dump maps file for debugging reference. */
 	maps = fopen("/proc/self/maps", "r");
@@ -101,5 +129,6 @@ int main(int argc, char **argv)
 	ksft_test_result(misalign == 0, "Load Address is %saligned (%#llx)\n",
 			 misalign ? "MIS" : "", misalign);
 
+	check_entry(extracted.load_address);
 	ksft_finished();
 }
