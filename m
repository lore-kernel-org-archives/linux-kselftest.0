Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577170;
	b=xKzlrM5lQ+EXCkINy+GAXOqNweS170gf1hlCaRlvengTqSEB8jafrUMtjovWOe9iiXVh
	 dwcIHzod/6xyB2XT2nOKdXO+RjlMbcKyNFYPFDfbYEkpKJaadCTf81lQwWU2CSa9cmZh7
	 x5eiaAQS75O/S369RJAMtSUsJutjanb9QCUP+iMIEeRBg8JBNWLTDPCHrNXygRr1IxXR0
	 95NOyQqUVvZGt4UHfbT+buAmF7FISAagMkuZ8SsKH7y/h+8j27j/S/OEmDwx+4ewoojkn
	 R5P9nbItVU9DSEGjL6b2Djcnt6Io4DmcAhDILNQsEW26Ih78dtW/m/DKBrJJz0ANJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577170;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i1UKl9LiN2QblbsshGDHen+OWHHW9v6qGgQ3O3ShA5Y=;
	b=q3DP/RzequL6UdytwuqqdqvhHdv95cU8BSvWcXDaHHrIHYqM/gLBVf0rVawgKR9zDMJr
	 1EQ7BnVJTOy6PSgP9AamfcKzkSd3ygZfGn+9FA+H4gd8AmFJTQtWe0stjjlmMp2fSVqeE
	 epN9Q82rMVKM5WZeHyl82HQMjQZ/nrelS/KWqCV/zjIkerQNm0kY/9agO5tVXW+S9Wmuj
	 vn6hBHB4q+tLowTKQpKguzsY7kZzRamZ9TZ7lW3/30AwVSk5NEAcVqSzE6iFxJhVRvcMY
	 2mDqZCbPPgzNZzAzQc9ZshL2Mz1soL9m6Y+9wZuQEPPxdDuHgnWSEvx/1bUmQa810tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="VcfOdjw/";
	arc=none smtp.remote-ip=95.215.58.151
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B64606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VcfOdjw/
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=t1PbBzKnFi77psCTcbTyqW4BKlf4S+bL2fXJMZqw8dM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797577166; v=1; x=1798181966;
 b=VcfOdjw/9CnYOfNFdOqTUoe3PmU6O5c8vJZ360h5q1vpXqynNZiikxlgHOV4ihfOjupDOatp
 dzijdybq524BkilY80OARxWrZolJs//C+VLH0QjQr6Cw6cMt8j+L1vQY6HVySTcCDtlVJC94+Fz
 F+DHpWTqs+H6/5HM1BWhfu8g=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c8c279d3489c5ea0;
	Fri, 18 Dec 2026 06:59:26 +0000
X-Mizu-Trace-ID: c8c279d3489c5ea0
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
Subject: [PATCH] selftests/seccomp: Cover missing filter flags and return actions
Date: Fri, 18 Dec 2026 14:59:13 +0800
Message-ID: <20261218065913.623033-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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
NEW_LISTENER is absent.

Also add SECCOMP_RET_KILL_PROCESS and SECCOMP_RET_USER_NOTIF to
get_action_avail().

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on next-20261217. All 142 seccomp_bpf tests passed.
 tools/testing/selftests/seccomp/seccomp_bpf.c | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/seccomp/seccomp_bpf.c b/tools/testing/selftests/seccomp/seccomp_bpf.c
index 5d3f1cf00830..fbb9c2fb2475 100644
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
@@ -3346,9 +3359,11 @@ TEST_SIGNAL(filter_flag_log, SIGSYS)
 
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

