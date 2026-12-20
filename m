Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802903;
	b=w0KIYf9r97QnQvkhqtEH0U95nC8Ydbl2XfLDodPwsDyzC5sPMTMWOG6yO0noW9IuC0Li
	 xC75PhEOn0J2e8AmIjweByD05YDke8hB4V6z03TjGalgeCMk4f1FnUarY1x83RNbZwQzr
	 JyT7St8U9LGYyqKj/GtIA/0vwRN0qKoYmh2/bStCLmOYT1MmBkydeiXrNEyA3CYre0kiU
	 +JpzYI1af9UPVY/HJ5xblrx15iuc7uz7Ixngkk0V6SujlbDrvGka3rr/bcY2ACTnoeZ4z
	 MhovZ8UiPOyAjJ8p63bWUGVag6sZ9JgdSV0fMnqPfe6Ag50BTfWsJ6JDgEYT6MvnkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
	b=RIf2YKU2kFhQMa16o1jfS2jJLj8lIGC0V2ghM73spZQ9bZhi6lK6xqlx6HUPhu2BDO0W
	 fi/URhGxmlt5z8Joc9Qv6MFvVDaDigpA/bDQQhZCWMyJJsAmj5tGxbr2+wvLRe4u9NLPU
	 jBqENiHUXpBUZphayQRUJ4yK2KqA9VAr7d04Fvs0jBy/NTRLKkz1yoj2Yxt8mIOxWdcFd
	 kHpeYn81LFdm4C9WexDPfJ/C0rR8EpZE7FkOA5XB1JRv6X6jTdSDqanKTE55kxsY//3jF
	 F1S6g0tbF2IWWFhZPebUeiWV3I+H7fKzmSuKpRwK5ByLdA+/PB7MEVFSdegc+VeZWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IoF+vQKH;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780D6606A695
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780D6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IoF+vQKH
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso7277855e9.0
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802902; x=1798407702; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
        b=IoF+vQKHVwJ/Me8RGxsIFSYpKghXPzKGjpS+uyxomf5ztobskD5KYeO/DXm5U2xVIJ
         nJLm3L2mtqfY6s2K/pIqdVslxHJQSYDE277gckQUlrZs3wmfIU10EJLBwUxPWUz09U8F
         eWd07ld0hPSd7ib+fjne/2Oqvkz4GS/U9mSrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802902; x=1798407702;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
        b=NmUrsyX9vxm0nR8/Ismr/v/gSuN6epinjOdG5d0phnbsP74d52bdYpzzaH8RSaPnJC
         LYAH8I9acGjyvt6Ra4xFXzlCSgeAGI+fB2raj0XhPaUMqSHy5SXO+cQw1tFKwpd+gGef
         4M6M8lMtPxTp6is1GJyRsa8cKeqi7NZSrFVYmITc58sjFTcu8rDTQAjrGh0E8jxhGSu6
         anm4iAn5J/xvND689KzYLLNAZzoTOUFpmkpDS285WEIEwpSc/TCXVKeG8DFLKAlHbyHO
         ps/fYQ2uIg/WZh6fnVarn/+/vTpWPzQZRh8ygHHpauCztz6K5k5Yf70hOIannYTQbpae
         7bKg==
X-Forwarded-Encrypted: i=1; AL+hErEHMbCbEQSJIu1uoBOkTlFLWwV5w2gdfrp+RswrSMIMu5UR2/FHgy5+vpcAnAKFYvOM8mgo3oF12r0FiwU1Rks=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/zAkMWjSvykNZGm5sKApNUKX/HTYaK2Tq0CQc93hEY7NS+/jV
	C9NqBI9ikosDjIJjIPUhycmgy2DnNbVgIBsKrRGzEaWeZHjNaoDlSRPC1sJi3wlm6go=
X-Gm-Gg: AZFdTZcSJT4mJpLmIX/UtCFvukgzMvznC6ibZxxAHRSpJatfPCQ+i3iuttnkKRn76AH
	stpMb1yCB/tx02DVebn162vLKybaIirg/X7tQBkPv94+aDUjtVmAEkcDN8OahvS8zuRsQ6QrOEx
	zGQ6OkvdJhGCyjIRulWgpBlTvNLwG8/jqVdd/NAC4n5qzdYae+c7R+9MV/EvnWhespr9r/UbV/O
	NyQqn587taSdgHNp8dr5nkGiNGzlVstizqIwBMiUg3PXNdUz8AMehiX8oGNwHz3CME6CRrQ46kD
	/kC+ilQqCbpc/vECQDo+msTV12c/vuIjw2BUAVAixmA91pN2iD1x3ALA3UPrxM00QNe1fDDcdX4
	z5uFtHC8hjiSyxnvdgcMB2f9t9XmWshz/eLMST1SP1UanXx8wiay99OaYtJtTAZpGMdznSgGHgS
	+gfZcaCqwPEUh6J/0W7yhyoEkVJBBcegm2ZNgQCxtloG1P0ELryT2vnU/diuGwyb/+ZtnEsJbl1
	9m9U1jJl6lFEyeGYs8joHzu4eNeRg7Djh8iWAXBEp64Ip6VmMAdPz0NC4fH7/x7yJcHy7F8hKvn
	57RO84Z+XScm3+YG3qmZ2pZ3JGgIt4RbB54HaPgkqKdd+xT2ygGFJgMYmmyE5Df/XxPa9+znXDq
	4o1b7JKPTBB/r1ay4qoWRClPIf2FhNVXeEGys2v6JHHG5ZUflq9NVK3GMkoiaGIegTgV3wvDNPK
	+O3jVONlG7TTQD7DlHqwkUhbZK5NewJwExXn3ZzoFn3XkXJA1pTP5IRVVXliDrrjQhKr7aWpcCF
	gHJ7PxMag3dHneOb5zVbJ2BLGuvBtYdEPpdVKl2MH8=
X-Received: by 2002:a05:600c:6748:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdb28b5f72mr79903435e9.28.1797802901930;
        Sun, 20 Dec 2026 13:41:41 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm9182259f8f.24.2026.12.20.13.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:40 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:38 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 74 +++++++++++++++++--
 1 file changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index c465a938ec99..003ae2221c53 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
-static void read_luo(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -54,6 +55,11 @@ static void read_luo(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	read_sysfs(LUO_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -61,13 +67,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_luo(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   LUO_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(LUO_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(long retrieved, long dropped)
 {
 	char state[16];
@@ -111,6 +143,10 @@ static void run_stage_1(int luo_fd)
 	expect_state(state_before_open, "none");
 	expect_count("incoming/sessions/count", 0);
 	expect_count("incoming/files/count", 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -144,11 +180,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, mfd, stage;
+	int claimed_fd, unclaimed_fd, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_state(state_before_open, "pending");
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -163,6 +204,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -170,6 +212,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
 	if (luo_session_finish(claimed_fd) < 0)
@@ -177,6 +220,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -185,6 +229,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.56.1

