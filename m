Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864519;
	b=cQAvxAzkyXAH4hmPVEndCTO4kxoTqXPJmZ0lAZF/81vYnuzI+LnJ5wshe172OsLr5vvD
	 Q/mbg7rV32PEcoUbxWXiJpHR5NFrwud8E2wdPleFS0oQ8zY5N6TMPxU/FWWU1SroFHbh3
	 lJh2jj2jOnu/ofV+PI2wbCNTyl0b5l7y8DH5zNTLGx0nDPwZ14kDxKksD9rSHOp2h+P+Q
	 ghgYbEnGI7xqe/GdP6iOPS2+wJRLyjAknVVONyCqWs9pfkkWdTVnYVmgrr8yBLMou5rsR
	 XI9pIL+Z3+Ot1rXXcPfslcOj+y9C1gR2fuBKEw0CZh6xEwfXGli1nwRTinQt4FGnz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
	b=kFGRW9jtXiq+aNAqP3AdCPkFL2lRh9Ej49qg1tZDxhudzyHv7+/owNipmTNpZ8QhJRp3
	 5BeYS0fvQBn/8cHhIo0l+OKvOo2AQieZUrqjY6zi4wArSrCsF/c/h/YHT3CPtXVwYt0CW
	 6jlSqeaP+QJdW/5tfAsYWbyVk310U4DhGORywCAE1DF+F9hVenF9bC6i2IIAcu3FX36O9
	 AkMe6O4EH6xQ/VZ8ZtFn4Is4ElNIx+S+ZUo/DamLd9Z9+3ZBrT4B3GygRdyqImvGnvsH+
	 A0DVF2OKehCjmsh3vtrkeLmUiDFJbsIwy+u7lUWceuJXRG4X3gEn9aPdZfASHfkPQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpEM8GBB;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373DE606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpEM8GBB
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso512412eec.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 17:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864518; x=1797469318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=IpEM8GBBIbphrkQKPJhf2nX/lUbuDFqxIsV7Abaj1/bXOHwGlWEpeqYCv9eQXDXZff
         3XDMViRpPkpilx596PbTufr7yBzvzzDAJLqZcWNvoYhmfSvShaVpgH8l1pYHpjejPN/v
         WxjIpw9XFA+BDOT69t6DjWWlq5e7sjrUQ/BzaYMQFGChVaQBczW1NZL9qlKcaciuV63T
         ouFu/4MrDd7WRtceqoOjN1wZ2/sHemm1a44T8fSA4AQWq0EebMXyvCYAA+ZAbDf/VBBb
         8T1oCyZsnKXi1pDUeY1oI4L7QsDCiz+jvhK1ofesXnZwCpsmTxOwUaF5LD62wwo8uwcb
         wDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864518; x=1797469318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=WONBRYyRel4nlZdQ1wQU5HCSwlzvkbPB8JTVxDsXonnWuJkEwMcogQU4S4QXFPshyE
         nsLssWLwJEw7RetT/22NoQ73nbV/M7mmpgiv6InxyOgUuuuI8+Vhzlpgrx0upT3cGm9A
         nNi0yAWgzKUT4bBleAMLac27hNsTh+YeCNfkjkeDXXB2dfiMmriUJL/1O5+WLUDnH0Hh
         t2POieefBFAXWoUFHSKJEv/dM+FfVLqoKwJ2EzCxkngNFR+8TOF/p2oMRazbl0wLkSMg
         wQ8zg/hjgpkx9Kt0puM1/Rtoa5o4XrTHhT6aBTZ2E8dts8tdx7hVm6ysB1YNI6YmrRIz
         hHiQ==
X-Forwarded-Encrypted: i=1; AL+hErGuvDP2g1gWkyUdwXWgbo+kDOP/iaCRvccjiZI/1Ex+sYDB3OqU8gdBeTkBEQ0sec8TZqYOHPeU4Em0T5DSxR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHG+WAo38YZZ3HBCjqEHFyJniKfibqDc1IYL86/lRsEvxDxonVS
	yXvZRXINBxGBxboDOgZbUF0t3zSHiCAN/CSGiuhqmX5tPncDKUg18p56
X-Gm-Gg: AZFdTZev+FqJ+w2rZiRjVQXrtcK0A4iOtjbfhp0RsEWAdIyYSc7rOs4Ad+PdaXYR6aA
	7SmdjzTNrfR0ga2I8DoimlVD1ucId+BsUfGo/V2hL5dvsG+PKCsbqhUMcVOEMHGrjDo3qAY3qlG
	YcWb9tzA8BpG6mgQZRVJ7Ak+NpNYOGZCI5SM3YxrOxr/QWL8IeadrXxaTjy2gy9xG4BvqyYNuXv
	J+EoC/LZBjnMRY+w1AY92MjfswGdqskB04EkRfTPG/fc9xxKVy7j1tdr51x4E9IegKDCeUihYul
	f3R4PKHLOXqIOJFObOXSGglDpZCQQNCzYD/oPOBKBRy3cwyMEvPAkHCI7ml3KZIGmcK+jLkRPHZ
	/92WLYODrvw20t5GPo+iFNIcX7tsqaSEa45wwdngHgkZHqruDqMiKnf4iQgKwswIpvdGVdvg4jO
	JJvWtbrQkuwex8gAGB9O8d78hhMOkMLynNpD+XjfOZoQ6XDqg1kfLtfZwdLD2WcpjqUg9hBOpL0
	Gk9KLkTVEtUUQyteG1u3nzkHkOXEMtO+w6l2xlONqic7r4szh3XZgQtuYc5ElTXTrJu39XKpJLc
	yd7vmSLA5i6KJG47WuxVjLhGv6n5SFjq+dx91GP0fMzxZaV8poRaYQU3VoKyBC3oVsk=
X-Received: by 2002:a05:7300:7fa6:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389ccb3fcdbmr1825476eec.13.1796864518073;
        Wed, 09 Dec 2026 17:01:58 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm26748796eec.3.2026.12.09.17.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:01:57 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Date: Wed,  9 Dec 2026 18:01:25 -0700
Message-ID: <20261210010125.723547-1-studyjinhuang@gmail.com>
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

test_memcg_sock() creates a pipe for each tcp_server child it starts,
through which the child reports whether it could set up its listening
socket. Two error paths jump to cleanup without closing that pipe:

- if cg_run_nowait() fails, both ends of the pipe are leaked;
- if the report cannot be read, e.g. because the child exited or was
  killed before writing it, the read end is leaked.

The leaked fds stay open until test_memcontrol exits.

Close the remaining pipe ends on both error paths.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Tested on x86_64 (7.0.0-43-generic host kernel) by running
test_memcg_sock() from the unmodified test_memcontrol.c with a non-root
cgroup as its root and comparing /proc/self/fd before and after it:

- with pids.max=0 on that cgroup, clone3() fails with EAGAIN: both ends
  of the pipe were left open without this patch, none with it;
- with a 512 KiB stack limit, tcp_server() segfaults on its 1 MiB stack
  buffer before reporting: the read end was left open without this
  patch, none with it.

An LD_PRELOAD fault injector forcing every other exit of the bind()
retry loop showed no leaked fds and unchanged PASS/FAIL/SKIP results,
and test_memcontrol tests 1-14 pass (the inotify tests after them block
on this host kernel independently of this change).

This is independent of "selftests: cgroup: fix unreaped tcp_server
child in test_memcg_sock()" [1], which touches the same function; the
two patches apply in either order with the same result.

[1] https://lore.kernel.org/20261209225026.714127-1-studyjinhuang@gmail.com

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 tools/testing/selftests/cgroup/test_memcontrol.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..c0dc41cb8cdf 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1444,12 +1444,17 @@ static int test_memcg_sock(const char *root)
 		port = args.port = 1000 + rand() % 60000;
 
 		pid = cg_run_nowait(memcg, tcp_server, &args);
-		if (pid < 0)
+		if (pid < 0) {
+			close(args.ctl[0]);
+			close(args.ctl[1]);
 			goto cleanup;
+		}
 
 		close(args.ctl[1]);
-		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err))
+		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err)) {
+			close(args.ctl[0]);
 			goto cleanup;
+		}
 		close(args.ctl[0]);
 
 		/* Skip if address family not supported by protocol */

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

