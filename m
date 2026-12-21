Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852044;
	b=kujD8EgL/T9slMNfLAJ4iqnC1v0JUqOcEmaysMWn7Ccpp95qjf0Pm1atdPHG4c/P7sqY
	 w99MfXgVmsVAt9eLDOsQCxW05k9XpPo97jiGMpHUvwVHD/dUHSWdQvMeLg3C6XfcCdH5u
	 /eZipHjH1pJevdoc5zyxMaC1WmXmNBjnn6mERIHyd58ImvHVd399U+Gl3klFydY5WAsXz
	 8v/FtcKUJQMqLe6XygheaJLK4AEQ3PetUn1xyGX5Tv9rhtJR5PE+gAuOixM+nRs1iztem
	 E0hRwyAZHkJnXm0D0ocwu+xybo1FyCJj/K5JuK5U42AsmuD6c8NoqPCn8WFhKNT/Bhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852044;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3JiTejg+bIqjqUgnMhTsQz018QGX8p3B+W1by4umfcI=;
	b=rhHiybhl9mstI6MOV6kphngErl+q9Yd+3QawR7cPWHa66wKxIY1HKRobiTZ2xrPH4mww
	 NzGtICf8Rc3EMo+x6VXMHq+lkosLZ8m2vsseCTN/0M7gYz//gwjz0+4foMiQIIRlr5Ft0
	 i9izSq+zu1+5FjpD8Pp3eUbgRu9HFYA8xmUALH20AfU/LhEs29bF5aBbmehyP1gCMo7yJ
	 iilEsofe0EXM9M0sz8tQbUFoXwNYEvxVEBeZf9rlYwTEzaL5mcUfo5gvrzvdq0fAt/T5O
	 WNNDa45yuF2hoFDjnJ0YjsY6hn/HPoH5tJXDiu3B9p4Dn8AZcNLKCqoDM7Tc7ehDAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ccKXEuL3;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB6A606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 11:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ccKXEuL3
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j1pb3NPfP+9Y4bnNIhX9Abv3yzP8/PA/RmxahkNbVUM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797852040; v=1; x=1798456840;
 b=ccKXEuL3J9PUru9+u8lwTZg3Rsze5VfPTILUHZ/ki68j+dpOxySLPcXZg6srxyaM0xDvT3/x
 eUujGASQmDe0b9HCFIzumfx4wvz91cnhZYyhJ0cjPJWcOSwK/HDjY1WLSjtAi0Gs50FeReTcrLC
 s5eyjWTmtu27s3l7hnQyMjco=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa737b23582dca31;
	Mon, 21 Dec 2026 11:20:40 +0000
X-Mizu-Trace-ID: aa737b23582dca31
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: kees@kernel.org
Cc: seccomp@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	shuah@kernel.org,
	luto@amacapital.net,
	wad@chromium.org,
	xiyou.wangcong@gmail.com,
	sargun@sargun.me,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH v2] selftests/seccomp: Cover missing filter flags and return actions
Date: Mon, 21 Dec 2026 19:20:33 +0800
Message-ID: <20261221112033.923800-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218065913.623033-1-cui.tao@linux.dev>
References: <20261218065913.623033-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

detect_seccomp_filter_flags() is missing
SECCOMP_FILTER_FLAG_WAIT_KILLABLE_RECV and
SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV.

The test derives an unknown flag by shifting the last known flag
left by one bit. This currently yields WAIT_KILLABLE_RECV, which
returns EINVAL without NEW_LISTENER, so the test passes even though
it is probing a known flag.

Add both wait flags to the list and set NEW_LISTENER when probing
each of them. Omit the wait flags from the combined test when
NEW_LISTENER is absent. Also set NEW_LISTENER when probing the
next unknown flag so that future flags requiring a listener do not
go unnoticed.

Add SECCOMP_RET_KILL_PROCESS and SECCOMP_RET_USER_NOTIF to
get_action_avail().

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Changes in v2:
- Set NEW_LISTENER when probing the next unknown flag (Kees Cook).

Tested on next-20261217.  All 142 seccomp_bpf tests pass.

 tools/testing/selftests/seccomp/seccomp_bpf.c | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 5d3f1cf00830..922909acd96c 100644
--- a/tools/testing/selftests/seccomp/seccomp_bpf.c
+++ b/tools/testing/selftests/seccomp/seccomp_bpf.c
@@ -2507,10 +2507,15 @@ TEST(detect_seccomp_filter_flags)
 				 SECCOMP_FILTER_FLAG_LOG,
 				 SECCOMP_FILTER_FLAG_SPEC_ALLOW,
 				 SECCOMP_FILTER_FLAG_NEW_LISTENER,
-				 SECCOMP_FILTER_FLAG_TSYNC_ESRCH };
+				 SECCOMP_FILTER_FLAG_TSYNC_ESRCH,
+				 SECCOMP_FILTER_FLAG_WAIT_KILLABLE_RECV,
+				 SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV };
 	unsigned int exclusive[] = {
 				SECCOMP_FILTER_FLAG_TSYNC,
 				SECCOMP_FILTER_FLAG_NEW_LISTENER };
+	const unsigned int wait_mask =
+				SECCOMP_FILTER_FLAG_WAIT_KILLABLE_RECV |
+				SECCOMP_FILTER_FLAG_RESTART_BEFORE_RECV;
 	unsigned int flag, all_flags, exclusive_mask;
 	int i;
 	long ret;
@@ -2529,6 +2534,10 @@ TEST(detect_seccomp_filter_flags)
 		ASSERT_EQ(1, bits);
 		flag = flags[i];
 
+		/* Notification wait flags require a listener. */
+		if (flag & wait_mask)
+			flag |= SECCOMP_FILTER_FLAG_NEW_LISTENER;
+
 		ret = seccomp(SECCOMP_SET_MODE_FILTER, flag, NULL);
 		ASSERT_NE(ENOSYS, errno) {
 			TH_LOG("Kernel does not support seccomp syscall!");
@@ -2539,7 +2548,7 @@ TEST(detect_seccomp_filter_flags)
 			       flag);
 		}
 
-		all_flags |= flag;
+		all_flags |= flags[i];
 	}
 
 	/*
@@ -2554,6 +2563,10 @@ TEST(detect_seccomp_filter_flags)
 		flag = all_flags & ~exclusive_mask;
 		flag |= exclusive[i];
 
+		/* Skip the wait flags when testing without a listener. */
+		if (!(flag & SECCOMP_FILTER_FLAG_NEW_LISTENER))
+			flag &= ~wait_mask;
+
 		ret = seccomp(SECCOMP_SET_MODE_FILTER, flag, NULL);
 		EXPECT_EQ(-1, ret);
 		EXPECT_EQ(EFAULT, errno) {
@@ -2577,6 +2590,7 @@ TEST(detect_seccomp_filter_flags)
 	 * added to this test
 	 */
 	flag = flags[ARRAY_SIZE(flags) - 1] << 1;
+	flag |= SECCOMP_FILTER_FLAG_NEW_LISTENER;
 	ret = seccomp(SECCOMP_SET_MODE_FILTER, flag, NULL);
 	EXPECT_EQ(-1, ret);
 	EXPECT_EQ(EINVAL, errno) {
@@ -3346,9 +3360,11 @@ TEST_SIGNAL(filter_flag_log, SIGSYS)
 
 TEST(get_action_avail)
 {
-	__u32 actions[] = { SECCOMP_RET_KILL_THREAD, SECCOMP_RET_TRAP,
-			    SECCOMP_RET_ERRNO, SECCOMP_RET_TRACE,
-			    SECCOMP_RET_LOG,   SECCOMP_RET_ALLOW };
+	__u32 actions[] = { SECCOMP_RET_KILL_PROCESS,
+			    SECCOMP_RET_KILL_THREAD, SECCOMP_RET_TRAP,
+			    SECCOMP_RET_ERRNO, SECCOMP_RET_USER_NOTIF,
+			    SECCOMP_RET_TRACE, SECCOMP_RET_LOG,
+			    SECCOMP_RET_ALLOW };
 	__u32 unknown_action = 0x10000000U;
 	int i;
 	long ret;
-- 
2.43.0

