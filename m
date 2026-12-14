Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273023;
	b=1vgtJ0l6IoRIQlNDhXvbOFHUMnFChFeY2bkzMpDnXxweef1RWPjhXFoRIA5d2n/5Yi+j
	 mLBzMPKQYO36Sl2m0MaNXj5+BNk31bZb8RAbnSwyyQYrvcmsnrxJV0hA9GRLqzuctY8GT
	 o/0nMTEEOCW71lvTbNnpglQmW50ruEOkFQ8uiragiCCUyAgLBEsBkrJaJCyigHQLCIIfL
	 J2ClbESV0QqRCrIyHgggHcIal7YTR9XOBQXHqSNORNO2ReY/UHypxLe49SHyA8NSpi2yN
	 kvARP6G5vnqyFU8MxQ76QK8vt0afyGTYAtF0YSIbrYcz9I2VVR1WSmJKx59hCKCpn6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
	b=KdYmXDmtGCt0vRtMpFfw90oorDdDPDVDUAIVFyxRKX2/V+oFEdWkAJ/YmyTc/PdPx+SH
	 zO17ESEhd/iQf5cmn6VaSyGfVs3IoZbEhA6D+elWkQAioZ2WxoqV/WMsm2s4KoEdkPk7V
	 mKi992ihd7jj1Fl/87/uyoWVsy1kHsr/NU2Ls29l4pYjRDqmwKdqmI/izF9FaL0FQkjsU
	 4xlP1EFWwKg870Ga3/RfqYycF8BVel7w+yuJl1rG65Zdw4w5iRAH7BgMMQuPEosVZ+j75
	 Hv3fx6PPnNFOzZshpL3htTUTPU8CdpGC4lGzjo3zd7NHa3pjeetXzObXnaLnAjJ2Rjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gzhpDzA3;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A985A606A6BF
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A985A606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gzhpDzA3
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71c7a86f81bso816919eaf.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273022; x=1797877822; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=gzhpDzA3ORRZLccmTn39TJCmIR83CnmaH369lMkWrbT/hTDs3nGtj/3wQs87u3iNCU
         7iLIOuqjOTkorckexzt38gtZsPQOFpuiS0tmrFrgR1AiDVbaV8LSxBUCXgEKYqPyOV6Z
         zS75nhLBY1oF09l1It/9y4rMA/kSqBkmqSGFC9TB2OVOJc6LANcKKJHiFuMmhYws5Rye
         oGPbgMXFs62hQfVShktr01vo0OVvAPZ4sP8duI+loPP5LdUm+Bj1wSUNPV7PdzR3Cgy7
         Me6kpfkvvYsOQ3ccucERRvpdn85Bi+wJChmKp3R0hJinY7sg1OiSJ2pg6jJlNQmGC2ES
         vVnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273022; x=1797877822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=dCo3UNuFyEQ2Wx/PLsie0EFKjirghIM+lkpcQtLCgWbMOPbeAjetTNkK9nz0sUleXy
         30WMUi/aEiL1aVtdxnRerxuliaTeR4t536BgKFpMpbGoaOagzocyqBZuwIrTIPx5iHMp
         ZkmXwDDTiqE+K72WtNtaodDGUqz8L1m8KRHnv+18IPnSjS8RQ90gZxHqELcJcySsIsuf
         as7FGeVMhXURvTR0WFswf17BnNjDb/tbaXfi2EFJmZ3L9AQ2CIGe0Wg7SImOXtUh1MVa
         nIryDzKpQziRdbPSD/NO7fyAQTTRXMW/XlbR6uVsNgqZiZNiyXIiM1dkuRTI+0kOYT8M
         Icag==
X-Forwarded-Encrypted: i=1; AL+hErGSD9HOs4hzh7+D63ecz8I874ROsiydY2ukaeuIamxdr96+5SJR/YlqAFvbZm2fKDBmdV+/e1CULQ1dVoz7O38=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7W864fIb3OQUyaUOHt4Sj49X3ArMb/ZzgQ5TKrdZ78B3WZ6xn
	m3SeG1oMccile97JISB7lkjaHvQQunWyzecbWzNFlzj6/U2vSySsscUtVoQ27fSuXXyqH8/9bOH
	ZL/YbJrLBKnFAkw==
X-Received: from japv23.prod.google.com ([2002:a02:cbb7:0:b0:60b:77aa:12a3])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3084:b0:71a:cf47:2b68 with SMTP id 006d021491bc7-71c5fb50e51mr6688955eaf.20.1797273021396;
 Mon, 14 Dec 2026 10:30:21 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:23 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-5-dmatlack@google.com>
Subject: [PATCH v2 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
the tests that run across kexec, and the init process that runs them in
vmtest.sh's VMs, as static binaries against nolibc.

vmtest.sh builds these binaries with its own compiler invocations
today, and this mode will let it use the Makefile instead. The
liveupdate test is not built in this mode since it uses the kselftest
harness, which requires libc. make clean removes the binaries of both
modes.

Build with -fno-stack-protector in this mode, since nolibc does not set
up the thread pointer that the stack protector reads its canary from.
With compilers that enable the stack protector by default, e.g. on
Ubuntu, the binaries would otherwise crash.

Fix two warnings in init.c that show up now that it is built with -Wall:
an unused variable, and status possibly being used uninitialized if
waitpid() fails.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
 tools/testing/selftests/liveupdate/init.c   |  4 ++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 31517a07f531..98982cd236a4 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+# With NOLIBC=1, build the tests that run across kexec, and the init process
+# that runs them, as static binaries against nolibc. vmtest.sh uses this to
+# build the initrds for its VMs.
+ifeq ($(NOLIBC),)
 TEST_GEN_PROGS += liveupdate
+else
+TEST_GEN_FILES += init
+endif
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
@@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
 include ../lib.mk
 include lib/libliveupdate.mk
 
+ifneq ($(NOLIBC),)
+CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
+# nolibc does not set up the thread pointer that the stack protector
+# reads its canary from.
+CFLAGS += -fno-stack-protector
+endif
 CFLAGS += $(KHDR_INCLUDES)
 CFLAGS += -Wall -O2 -Wno-unused-function
 CFLAGS += -MD
@@ -31,4 +44,7 @@ $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLI
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
+# Clean up the binaries of both modes regardless of NOLIBC.
+EXTRA_CLEAN += $(OUTPUT)/liveupdate $(OUTPUT)/liveupdate.o $(OUTPUT)/liveupdate.d
+EXTRA_CLEAN += $(OUTPUT)/init $(OUTPUT)/init.d
 EXTRA_CLEAN += $(TEST_DEP_FILES)
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..824c9da2facf 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -115,7 +115,8 @@ static int run_test(int stage)
 		_exit(1);
 	}
 
-	waitpid(pid, &status, 0);
+	if (waitpid(pid, &status, 0) < 0)
+		return -1;
 
 	return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 0 : -1;
 }
@@ -144,7 +145,6 @@ static int get_current_stage(void)
 int main(int argc, char *argv[])
 {
 	int current_stage;
-	int err;
 
 	if (mount_filesystems())
 		goto err_reboot;
-- 
2.56.1.987.g2ec0ab4260-goog

