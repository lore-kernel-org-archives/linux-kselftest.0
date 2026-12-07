Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670310;
	b=bc1s6AVlwd+eodg6GMDhaaj9HgwFOGB62x9jz7IgZF8BoU+0Q5sJfNRtko0aUI87eHu6
	 fNgOB/QQh+XHpf0WK8aTyWv/tzgnm/UlBqx3FUjB6qsNJifFbEJG1g7/naAIj13i/gYWh
	 pvsubBEPI6BUrLi2k2W8feS3t/ACxFl7IEiLkOSmF4YcWBAi0CkhGrYEF3P/eXfrdzWCx
	 aEsqxgvxYxfBg/J6W+8ZjMjeGkhQK3CekaZQlHbMgJH60769Qf3D1O6+PleS38atSM7J+
	 yHWSYKn7cleueFUUSXB+ApO1Drix7vveodkqakVCEdGFTcXjaJ457jIMqePEQ3ykvJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=28UbjsHWeUB7XfZehL8Xo0EvYpRtjc4lRa6XHAdKabglpV4+K16E22BXaC9992qPdfbV
	 I0joH30Nxz50Psm+AH2TslROqx7omEJyqjm7XrhwkOu8GwXA1XpgmRNdZnKRt1D+cFZPZ
	 7CxJje4O7D4rnB6QKE0imjY0C7dcZakduV/+mCRLOip05bu2fLPCJ56ElIu/Sjpuys7yS
	 7nJlgiZm1e7tY8arlR0mDLGMGeQ9vYqWvfKToTW5t6I/sLa4YpBVG4iTCXnyWy2M+bDHB
	 V7NxmM9pls5skWo82AXDtH0YaIqahjc4l8M9cBDGc1aUHtU4dwfuqTe5MoBv0ygw0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G2MmUOQd;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DA4606A689
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DA4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G2MmUOQd
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b0dba37a7fso27143507b3.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670309; x=1797275109; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=G2MmUOQdn2Y7VYN4UiFN3VPBVeG/GwSbvhlVa5alFaD1w4oZ1CojHdgt/cUlfSyZl2
         Fm2lIQeZmsrUNHM5qjDQ6FckIPSq9HzYg1NV0xKMXjZxjp5PrKX/fXYOyq9lW+0gTNAy
         j7nYh9qxtNZsQI1Yxy608QWflJkI3KwVk/LmE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670309; x=1797275109;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=qFWqGdGskV5ZEYk7MCeKc64892XFy7JiRmzIPthtv53uf39IVmM/QnorBJvOsnp1Eu
         sObgzYIw5r73Cig4dmMfbcAwL4WAx3YeBWJLbvyOoizyXcqk6OhVssuEAtUPbmjA/Qwu
         PNSyToO7msbkRPsPXPad/I9gohTXNKlRarM0oF+JVEUZKAM2VFS0iaodxqqc6rCnkGbR
         GX9B1HE8/+tcmBM9pfL0BcVFTdFYvpt9GMSav0i9t40ExLQX4oJ6znbkifcBTyvLLNx2
         aa5N/23VfCjxSNFCmsPt5clqayV7VEVdWj7WZFC598WQLtgWVVtYD65tnYnGM8W3vXZy
         /anQ==
X-Forwarded-Encrypted: i=1; AL+hErG5jaPqxPKSYFPzPQ27t/+3ZLjjHqaFsjCKkKIzwU0FTfkAqAGSuxIStwScSO/9Q/YdAdmXoV7fQMg6qOYwlQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv43xlON3DZOM8hJX7wvPufnuOB5v+OtK2aw0hPYD+8AI5Pqlc
	Y/Ev938BQe8Blty3IFGi2SkDr9z46evjaaE/+bQvW+cAh51LGW2sALrWywQvDi5Fsy8=
X-Gm-Gg: AZFdTZfOGHV78WnKulcszDPannvdlHSn62/A0RoV6TXv5vMJ7Morjfkoqy2nNH0E+i9
	ikzMZnT0MihMiDerxc743SUKdDRROZZagny7IqKQbO8E7Qse0L0h/z4kw5bqi39arhu/fiUtNF8
	b+LIvf6eNLrtAL4t99QcAM4lKjN35X43BYQKnfaGSSX3IeB37+qawuuQiREtN4g+I0zUhtNJEKo
	5aqoKNyBeBz9XvlyoQGxd1PgESqcSJwVMeUk/wBDjWH8xmyLB1JPNrn1dFaW7gJOeYg0IVlJocE
	SwfE3ks6rfmuZP5Fics3IWOlGZIKacnuW/7KkNqLzwmVfKn79yqc+Tt+FrI09urh5HhT5RIu8EY
	GyWXgoxp97ctyWrwY9VZ2XknskE9c8bzfOxB7Dj+WTXoDTPYsbVmU1dF/a1ew2DxnRliVwxTAz4
	nFzewLO6pk5IqRW0oMKK+EJLMZ+bzxS09XLDb0m1Bp52//8EWpB7RduswoMyzZvfND1fsPhgeW6
	VVV7h8nlGX8qCj1VtGwhM/pojtvzJCfoCR+JGd29lx6CqWEAxtcPK2K+yvbCLWXuktFa9/HET80
	KonoMnJFOH3nqk4BIok3zY32Yqz8u8dz4a3kTVwH4H9XsgaxwMmiQLUVsxI3mrtvg20sxCTO35U
	dD8MXA/KCOcg6cCcJU39EQJmneryYUxwn48KNwujiI6Rzqw29K5EwE8rW4KYkYZP/AjviIPqhpU
	Jm0NJbajHx6yDVe3pmQ9tUs1BWhbzjD/1f6Sz31RLrMCW5wpbxkmBTWLkQLGl/m5dGguXggnT7V
	xBtTjCpv+Vvj9NRBJwrqA0=
X-Received: by 2002:a05:690c:6813:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b660d9e0c5mr37692047b3.56.1796670308616;
        Mon, 07 Dec 2026 11:05:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm49855357b3.7.2026.12.07.11.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:06 -0800
Message-ID: <aae18b9d1db0033d109b0290386c8d36f18a7e68.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

test_kmem_memcg_deletion removes 100 child cgroups and then expects
memory.current of their parent to be within 64 pages per CPU of what
memory.stat adds up to. That allows for the charge that each CPU caches
for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
which is when the charge cached for it is given back, and the last
children go offline after the test has looked. In a guest with 2 CPUs I
saw this leave more than 128 pages in multiple runs:

    not ok 2 test_kmem_memcg_deletion

With the rest of this series kmem pages no longer use up the charge that
the charge stock holds for a cgroup, so even more of it is still there
when the cgroup is removed. Then it failed quite regularly.

To fix this let's look again for up to 3 seconds before failing.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/cgroup/test_kmem.c | 44 +++++++++++++---------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_kmem.c b/tools/testing/selftests/cgroup/test_kmem.c
index 30af47ad6979..52ffc617a5a1 100644
--- a/tools/testing/selftests/cgroup/test_kmem.c
+++ b/tools/testing/selftests/cgroup/test_kmem.c
@@ -26,6 +26,8 @@
  */
 #define MAX_VMSTAT_ERROR (sysconf(_SC_PAGESIZE) * MEMCG_CHARGE_BATCH * get_nprocs())
 
+#define OFFLINE_WAIT_RETRIES 30
+
 #define KMEM_DEAD_WAIT_RETRIES        80
 
 static int alloc_dcache(const char *cgroup, void *arg)
@@ -170,6 +172,7 @@ static int test_kmem_memcg_deletion(const char *root)
 	long current, anon, file, kernel, sock, sum;
 	int ret = KSFT_FAIL;
 	char *parent;
+	int i;
 
 	parent = cg_name(root, "kmem_memcg_deletion_test");
 	if (!parent)
@@ -184,26 +187,33 @@ static int test_kmem_memcg_deletion(const char *root)
 	if (cg_run_in_subcgroups(parent, alloc_kmem_smp, NULL, 100))
 		goto cleanup;
 
-	current = cg_read_long(parent, "memory.current");
-	anon = cg_read_key_long(parent, "memory.stat", "anon ");
-	file = cg_read_key_long(parent, "memory.stat", "file ");
-	kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
-	sock = cg_read_key_long(parent, "memory.stat", "sock ");
-	if (current < 0 || anon < 0 || file < 0 || kernel < 0 || sock < 0)
-		goto cleanup;
+	/* rmdir() doesn't immediately put it offline, so retry a bit */
+	for (i = 0; i < OFFLINE_WAIT_RETRIES; i++) {
+		current = cg_read_long(parent, "memory.current");
+		anon = cg_read_key_long(parent, "memory.stat", "anon ");
+		file = cg_read_key_long(parent, "memory.stat", "file ");
+		kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
+		sock = cg_read_key_long(parent, "memory.stat", "sock ");
+		if (current < 0 || anon < 0 || file < 0 || kernel < 0 ||
+		    sock < 0)
+			goto cleanup;
+
+		sum = anon + file + kernel + sock;
+		if (labs(sum - current) < MAX_VMSTAT_ERROR) {
+			ret = KSFT_PASS;
+			goto cleanup;
+		}
 
-	sum = anon + file + kernel + sock;
-	if (labs(sum - current) < MAX_VMSTAT_ERROR) {
-		ret = KSFT_PASS;
-	} else {
-		printf("memory.current = %ld\n", current);
-		printf("anon + file + kernel + sock = %ld\n", sum);
-		printf("anon = %ld\n", anon);
-		printf("file = %ld\n", file);
-		printf("kernel = %ld\n", kernel);
-		printf("sock = %ld\n", sock);
+		usleep(DEFAULT_WAIT_INTERVAL_US);
 	}
 
+	printf("memory.current = %ld\n", current);
+	printf("anon + file + kernel + sock = %ld\n", sum);
+	printf("anon = %ld\n", anon);
+	printf("file = %ld\n", file);
+	printf("kernel = %ld\n", kernel);
+	printf("sock = %ld\n", sock);
+
 cleanup:
 	cg_destroy(parent);
 	free(parent);
-- 
2.56.1

