Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856642;
	b=kLSHwvETtviCLltt1+4Gyx1u7YZUOp2bsoKvxChxX8hatHgL6cx4ZA4WnbYqXd3L107j
	 474umqbT8P/a92T7mwQyeKla4ur1i8YzHnEoywucr7CX7zQjKuq49YFz7jG7iaxLB/4wZ
	 oSKyWTXNGCbWH2yI8G2aQXZh27OgfCaU/ZGg00g/5JMIQEeFRFrm00JDth5Oc2ME4JM3u
	 FKI2TcJRSBDhQ+HaKs3hfy5C/pzSw5vu74J41mZA8DY65PriQbvg/rlE8nCZqyVaHX1JA
	 W9F3yDy+gQSu6JIdlVcjsowFskX6HLOvPY1lNG9oqPsIrGuqMsRPODinBHm7Vrthytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oWfGA/aUI2IsXTQD7k6/qlp1SA6IzC6LyrQURqQz350=;
	b=YWAc2Lu1ViiPrvDUMkczf7bwq8WLDBbw9ErbCOwDCto6nCSFSBvBJLqauLnG7CIy3vkC
	 f0J66sE3w7hRPLNOddtqcWPhNskHCVSoJiTWkjbCLQ7D56NqViqt3GMvTqcW+sUHrkD+r
	 UVjoMJuZzIZ3ynIlXujKk/7mds4gR6rCD8SJIWhR43CwdEgwBBFRmb8rkhxZyLpmta/rF
	 oF8q24jlfD2pfiuhSg4+ufpzAfuSKeLyMnvOHAjxDtJG18/ozzfeqL+TO/nd66KWLIKwq
	 Y58Mo9FfAH+SI16SeWDF1Jr8arsndVJwan656R3gAlzRHJj8eAFIjz1WSZXH3E9L8CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jY79SxrD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A66606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 22:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jY79SxrD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso428787eec.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 14:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856641; x=1797461441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWfGA/aUI2IsXTQD7k6/qlp1SA6IzC6LyrQURqQz350=;
        b=jY79SxrDdslvKU1l+3LlGaWXh+GLiaIg5h5wZK/rKTz2u4q6uGK13eLPK83EgXOgU6
         CcQ0IZT+MOQ+1qzA/8zRORiAz3+AgNVWMEiZqekfewmvBk8N785Cqk2k7Cwmkb8d8Wqk
         XXdC/DtnkZEsCiBhZm0ZACXEGc5AwvKG7KuD+rFc5MORH9DNKrcV5hMGs4XTSuYBC8kf
         /sy++0yrq38qmk9OI5aU9jzZhvcLH//NwoNZAUyXG59Kcn39It8TRH3DeTvXRI3X3gvt
         MVLduaDy2A/E9Jxuw6hdmazvWh4cc7kw8x9PgUG79Ay9BpcZM51p17itkv7VAF5vzywB
         xBHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856641; x=1797461441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWfGA/aUI2IsXTQD7k6/qlp1SA6IzC6LyrQURqQz350=;
        b=uQz31LaCCwGziD4TaiArRK8uoBBRuVL0V+cn/GQhGyaRg9huWIk+knWCGrpDaversY
         VDW/rR10ST2kmsj4eLx/nPRz42TB3VzQ1xuLjgaWSOMyqp9uy1UK5r9xNSbGx1Jmg59X
         TVnfVOzcUpom8YHbLu6E/6kiaecyKNplW7daubhiJO8/IPFszcdJKzMaVxlakgNBvYoa
         ZSvxmkzhimkkdC/QDoUpcLf60CXwNv6PwjR9hVepmTxBa0USExwZrOxWzsHT5HaGEtJd
         55hzytL576jlAjzUaiFk+2ZiRBnSBmMDiiuaA90yDQEkfuSBZ6ibe+jF/gSppEmyBuCu
         wQDw==
X-Forwarded-Encrypted: i=1; AL+hErG8T4e7ZhFrGnYYaAmNaAhjPKcFF3Z7swEOEfN+5xo3rn4Ri+wBVhxUaXIDQezpx5OmOrbGEDwD3mF8xV8AcwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFYbkOWr6WgzK36FRiOF1neUedTBr2N5C+YZXL0PSvmuucVwWs
	3g3m+h+DDsvdHXTm+WIlDAW/u2ZPDhXYD4Kqhm3YQbb2nYSNozL0OVVI
X-Gm-Gg: AZFdTZegunpk0D4KDwmBWa5oClUR94H5ZhJ4wVZTl5JhUAcMXssOniX7N6WtZxBzbhv
	4QGcda9n5AtWfPm2NFEb/0UxWpwk3urlQp1m1KlJkkbNEbfrIPb4LxMVXVgIJfn0hFzj6tzQcAs
	COCtaGxglCSUf0UYuBmqvV6LTQjrwU469/Nu589unp7y/38uFGPNvkmVAJfPagJtlrh4JcGZedg
	nuBcpR2CVXxC6oLHMBxVxBiVIWYUelRpQKWzQYDO3eIKRIa/5skCroHlGegf0r6wZZ7IMAfj2Rq
	jGjt0/owC+vRnm150NfeSHls7huK8gcUlMbQLTwQh+btxVRNLr5eK6dA/SH4rBpW24KGz425F0E
	fngkB/VfTNJgHTu0HYQohqkjqgu4FkdRYbQGDmzRQdJ54W5jtIPc+r4sDs/2S880IoZIqTX65QC
	r6EVOYHDIwqJz6gNmIPx+zLAHDjxVV3EcTCcoW7HwmfSOnnvM6g2Qk1JrCL2SxbRorQXCMp4gmx
	/7WpAoWItlXE4CChVwe0eJ/pSwTPLIPyQbH9T0jrLBfUDZjGUzfpLTaNgmUwR107TWlz+t6UeOp
	eCfQ7ldumDknFVQ7AceXux+3WDVWy18WPpi2me+BrzST
X-Received: by 2002:a05:7300:dc0d:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389ccaae631mr1171988eec.3.1796856641345;
        Wed, 09 Dec 2026 14:50:41 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm11062141eec.23.2026.12.09.14.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:50:40 -0800 (PST)
From: codingjin <studyjinhuang@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Shuah Khan <shuah@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	Waiman Long <longman@redhat.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] selftests: cgroup: fix unreaped tcp_server child in test_memcg_sock()
Date: Wed,  9 Dec 2026 15:50:26 -0700
Message-ID: <20261209225026.714127-1-studyjinhuang@gmail.com>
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

From: Jin Huang <studyjinhuang@gmail.com>

test_memcg_sock() starts a tcp_server child with cg_run_nowait() but
reaps it only when bind() fails with EADDRINUSE and after tcp_client()
succeeds. The other exits taken after the child has started jump
straight to cleanup: a short read from the ctl pipe, the EAFNOSUPPORT
skip, any other socket() or bind() error, and a tcp_client() failure,
where the server may still be blocked in accept().

cg_destroy() kills what is left in the cgroup and removes it, so the
cgroup itself is not leaked, but the child stays a zombie until
test_memcontrol exits and keeps the removed memcg around as a dying
cgroup until then.

Kill and reap the child in the cleanup path if it has not been reaped
yet. Reset pid after the existing waitpid() calls so that cleanup never
signals a pid that has already been reaped and may have been reused.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-68cf6348-7dde-41db-a48a-cef654f8cd98
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Tested on x86_64 with a 7.0.0-43-generic kernel by forcing each exit of
test_memcg_sock() with an LD_PRELOAD fault injector (tcp_client() connect()
failure; tcp_server socket() EAFNOSUPPORT, bind() EACCES/EADDRINUSE and
listen() failures; an EADDRINUSE retry followed by a pipe() failure):

- before: the ctl read, EAFNOSUPPORT, bind error and tcp_client() paths each
  leave the server behind as a zombie (the cgroup is still removed);
- after: no path leaves a child behind, kill() is only sent to a child that
  has not been reaped yet, and every path reports the same PASS/FAIL/SKIP
  as before.

test_memcontrol tests 1-14 pass with the patch (the inotify tests after them
block on this host kernel independently of this change and were not run).

The patch applies to mainline; on the cgroup for-next branch the first hunk
needs "git am -3" because of 79922ba71c83 ("selftests/cgroup: convert
cg_read_*long*() helpers to s64") changing a context line.

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 tools/testing/selftests/cgroup/test_memcontrol.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..471f081d1c55 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1419,7 +1419,7 @@ static bool memcg_sockets_disabled(void)
  */
 static int test_memcg_sock(const char *root)
 {
-	int bind_retries = 5, ret = KSFT_FAIL, pid, err;
+	int bind_retries = 5, ret = KSFT_FAIL, pid = -1, err;
 	unsigned short port;
 	char *memcg;
 	long sock_post = -1;
@@ -1464,6 +1464,7 @@ static int test_memcg_sock(const char *root)
 			goto cleanup;
 
 		waitpid(pid, NULL, 0);
+		pid = -1;
 	}
 
 	if (err == EADDRINUSE) {
@@ -1475,6 +1476,7 @@ static int test_memcg_sock(const char *root)
 		goto cleanup;
 
 	waitpid(pid, &err, 0);
+	pid = -1;
 	if (WEXITSTATUS(err))
 		goto cleanup;
 
@@ -1496,6 +1498,10 @@ static int test_memcg_sock(const char *root)
 	ret = KSFT_PASS;
 
 cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		waitpid(pid, NULL, 0);
+	}
 	cg_destroy(memcg);
 	free(memcg);
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0

