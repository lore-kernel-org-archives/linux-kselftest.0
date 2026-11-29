Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924834;
	b=3G2pRdJhY7oArRaWS8jWA9J1sHQaKVCv+WYhXoXBjgwq61djbUMJjS/emtKMvgmapnWP
	 zTV/J8CCVFrIrtiFs1su89ZN4PoYvp7LasaGTC75wuOdVFz5+GnY5nv9PLDwT4XDlyYI/
	 9SqzyBVpBr48CwX92tHqJCJL7UgJMQuJTGElEhwJQdKqzuqAeA80soB8N/2XxXcwE02S5
	 zFBxmAlyqbWuBX976pE5c3K1n5V3s9r+xSpqYTuvLRmss3fqRQfct+lfklxjD1ZZj+ySr
	 XBkct0Oj641vHG4soC6lJNqIrLbY6UR1NgsKr8SSD4pAU9/tEI/DS4ODD5XYNRNnP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
	b=03tkNKnlA3phEz0ctoPKN7lr/dbQSXKjZ/qAvANMnNQHuK1OK+WKZmsUgVWC3yWX6F5e
	 a9JXNjxtGzdVY/xvIotVbQ7zxNKiacRDwLPxHRMq1msNMew5qEPe/XRiKN4nIe5WnAGXl
	 RSmuSno1t8Xe57LbpwJesKoI2jWRTcqmuYwgdJRwNT7GVFFqkwiJuQh5QvbyeIMVWSD2r
	 CJvW9ScJn5laOyAvtF0y66Ai+p3DXUnTlCgOJHGJK/VtdlQIrhcgE3nTAqcbotDXBPrGi
	 1ECcdLQaMPFHR1ND74Q6Pndu5EsROoXkG/tOfpm25e4Q5A8RNNt9gMZ0+gy3sbT+QnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1D4KJU;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D47C606A330
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D47C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1D4KJU
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55bd96affd2so123244631cf.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924833; x=1796529633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=PM1D4KJUM8zmRBjbw+kppnop7fEL7bKA53mnbng5zZQBVNjx4rnSRVKKvwNVgPaFZg
         XBiRNTPd4kuRCpgbIXJpBtA87us0qeP1mcCKDdsYJWGTaHvly/O9Izwsco5Caf2hpn+1
         ePbIziazKffyZ20CmxoUp00fKFpnJlipa2DlhRT8Gr6kBeWIZM7rflyogXf9e63Zh2QD
         lYOIfJnPwokgOKKKzN3aZW4qSkNHEBFO2aQ4dYuVpgCOS3gpZZ8eJ9y9bD/yM7j+asz6
         vVz9m9iSfHPLOJh0UzM4f6Xat05Ac6NfQgS5suqWFdk4S35ACqZj1wvwK5DyMxAuAaum
         cJvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924833; x=1796529633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BMfICwFrn18rZRjtJ+tOjxbMNKDf2YtLQPFB+LFbbHc=;
        b=wiTmpRQAnQYyRIng0TDeYCnU+dXaD3YJoHPZPM4t/ysFM7e+f5wqmGXaX9HkX5pXBp
         x3v2ICGVamXCevBlgXgWxLIoIOYbG5yXQorKgb9UAtKgxIG+95FOlOMCx7pX5CRXzxGz
         lc3ouUClA2p0VF338c+9pmZeoW1YYnK/SCXT1n0qt6hf+KBCpqkF2nHpjCwBdbm6Fyfm
         ZkhlNPX67HQmwCo7OQeuqJI5Ron6Fg8nVSRnF3KVX79/42YjviBXkF3jQbuYsxn2JOfW
         EOvExKcRZdNNTdDZG8sFb4psA6rU98+9N3WhAUWbJNyoL5eVnCHVIxzLA2SsZCAzfoTg
         wQSg==
X-Forwarded-Encrypted: i=1; AL+hErGHR5qFxIrkdjaZPSoH1+0agQGrFOLHmjlB81mpEZUi/FIrfs8xiie0GhA72ynXIIquei43xRpVHrgQnqaRU0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zW4d66a2hOzXm4D5AjSwvFoWy1Tkb4ofzV24u5u6p++u1DbHa
	/gAxFgoMayiSCmvFSdv/5NHAl+bI+9nyfCovhtUZBkaFKDo1e7Tuw6Jm
X-Gm-Gg: AZFdTZeMyEXxinr7fVd+HqmmPcWhAfHJjL1YUR/XKixozRL/H48RjcA9SjkbI/7Y2IB
	KmPMLrxWqH7FzGhKMB17VEB5AQE0/It0En0i6LhhmD0KZl2ISjWbDH1FlfPqapRrY/GDo1ixww4
	ZXahQgZgjJmwjZVtWvi4B3tqELTEd8IT/6ujnC0dCOizmFVqqk4kllnoJ8ZdA9Yi87KmgvGHHPX
	q+D0d+W7/9yNcRVaUsDXSuIu9lDo0G3rSFGiiJ0UFXW390LP78ylqGAAVXsf7U5tpiD/KHKqYvx
	S5TiIPPxLFOFWMZ/ojhXJeJIUyvfz0E5glSl7gSFNtmJSLRJgf7F6V0c+i+daJIOuIP6/uQzvYY
	PwGJS2KSsxgRkqtAKUyTpcBy3/rToqXKQB8m8UDVdcJPejkhy3c0pNpvr7bocjRpMjkPlHZkL0U
	hpjSHjdcdMKj1aqBFlPOaZJz99uatIoZLO4moHYMbjEhsKxuP6gK+aaCIfvCS3gX1Cd36JkkPus
	pjwODDuEBadv4du+C6ntK8nOIg2QwTaVtcSQEprp0pFPDcd6MOi3jnhvMBZCVDGaHDX+V69BHTh
	6hgrNZZB5KtcSQoBhQDqAfMxBNtxJr8YE9I0DXJzMyNCE8mXBoFcBTO2rw7HRksNslXryg5Shso
	k+8Ui
X-Received: by 2002:a05:622a:8888:b0:536:54b3:157 with SMTP id d75a77b69052e-55d6fd0763bmr556556921cf.26.1795924833227;
        Sat, 28 Nov 2026 20:00:33 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbb8546ecsm104356991cf.4.2026.11.28.20.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:32 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH 2/3] selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
Date: Sun, 29 Nov 2026 07:00:24 +0300
Message-ID: <20261129040025.37113-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129040025.37113-1-ndokutovich@gmail.com>
References: <20261129040025.37113-1-ndokutovich@gmail.com>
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

mkdirty writes through /proc/self/mem into read-only PTEs and expects the
kernel to force the write.  That is only allowed when the writing task is
tracing the target task, which is not the case here, so on a kernel with
the default CONFIG_PROC_MEM_FORCE_PTRACE the setup write fails and the test
reports a failure instead of skipping:

    not ok 1 write() failed

Check the permission once in main() and skip the two ptrace write tests at
their entry when it is denied.  A kernel built with
CONFIG_PROC_MEM_ALWAYS_FORCE or booted with proc_mem.force_override=always
still runs them for real, so a genuine failure is still reported.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

The remaining subtests do not depend on the forced write and keep running.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/mkdirty.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/tools/testing/selftests/mm/mkdirty.c b/tools/testing/selftests/mm/mkdirty.c
index 68dd447a5454..427436330d9e 100644
--- a/tools/testing/selftests/mm/mkdirty.c
+++ b/tools/testing/selftests/mm/mkdirty.c
@@ -29,6 +29,7 @@ static size_t pagesize;
 static size_t thpsize;
 static int mem_fd;
 static int pagemap_fd;
+static enum proc_mem_force_write foll_force;
 static sigjmp_buf env;
 
 static void signal_handler(int sig)
@@ -91,6 +92,11 @@ static void test_ptrace_write(void)
 
 	ksft_print_msg("[INFO] PTRACE write access\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE|MAP_ANON, -1, 0);
 	if (mem == MAP_FAILED) {
 		ksft_test_result_fail("mmap() failed\n");
@@ -128,6 +134,11 @@ static void test_ptrace_write_thp(void)
 
 	ksft_print_msg("[INFO] PTRACE write access to THP\n");
 
+	if (foll_force == PROC_MEM_FORCE_WRITE_DENIED) {
+		ksft_test_result_skip("FOLL_FORCE write into a read-only mapping returned EIO\n");
+		return;
+	}
+
 	mem = mmap_thp_range(PROT_READ, &mmap_mem, &mmap_size);
 	if (mem == MAP_FAILED)
 		return;
@@ -350,6 +361,8 @@ int main(void)
 	if (pagemap_fd < 0)
 		ksft_exit_fail_msg("opening /proc/self/pagemap failed\n");
 
+	foll_force = proc_mem_force_write_probe(PROT_READ);
+
 	/*
 	 * On some ptrace(FOLL_FORCE) write access via /proc/self/mem in
 	 * read-only VMAs, the kernel may set the PTE/PMD dirty.
-- 
2.43.0

