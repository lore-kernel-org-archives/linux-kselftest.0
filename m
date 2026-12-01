Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142369;
	b=DwDYJD252PH+c1WNk7o8fUWjv+TkCODH8ev1dg7h4EAZLdcjFMcTzygDPaFgfFmSlHz7
	 Sz4CnFg2fmBrjJ+bc5fhuv1rgyvkFMX+lFWOzv3iHe+g1ihWF3h5zzh99nnadjj7MzkJd
	 ufAL83a9Xblp9WvMoGoUUD5HAUjI06w+0fnXpOXTaVjVTgtoqCdH5oSQvErsLNW2vu+/f
	 aBlMGBYypQOZkXKq3k2B+Zq1zbhYTphP5jZK5PADb5QvKlzgBQtYkfOtuBmJFHzu6Z8v5
	 1ttZ684jFW44yFdULuDJFZj+vLCgGZbBDB9X93ZYKErL65svn0oTDg7Gv86Keku5q4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WQ7gSuFsJ5BGEV9QS1KAUDxDZhXWbdjDhzVwsnwRLAw=;
	b=ldJ/d6VqxLzzVtr0NfGPmmSa6oj51WFlKGlqTjIwiCS495jFlRsXt7uvKomGQdQdMzDt
	 GuncUi6tq+htEv3bnz4pA+LVJc51hyAJI23z+MeqtTYkOgfUHHv6UsVoAib3qTVzSC049
	 fEEDTBfTQP+pEaunS9BTm1rkdYYrGxIVg7OUi+0FW8XEkRpASRDXNVugNswjp8HvT8SY9
	 JHGMYfOCgXEAqwteU52njb3Pc7t7AmShmSUkwwxGC5ax8IFfdX/cG9tgatZgZ4gsM9JFu
	 Qw/dfJ4OfvadsqZacM8egmY/pejryniiwWz4HXjoV0YXmhIsidXQsnlw/mipb2qSR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kr4jatO/";
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC6C606A33C
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC6C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kr4jatO/
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67990a45e02so12437197d50.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142367; x=1796747167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ7gSuFsJ5BGEV9QS1KAUDxDZhXWbdjDhzVwsnwRLAw=;
        b=Kr4jatO/04tafo0jUXvnNekPWvg5t6H9k6BDkT9R+18JoVUV2Mbc7Vmcw0rQJmZMX6
         xcpUCL9GO/epOUzLZV7P2ITh1qI854/THvIUto5JCjvQA912zB28IzN3l8RWdGNPnrBL
         V0WJkmHA+dq/YNbrRc3QvBjf0avMpNkSf8PGSRv8l560/JUKb7Yn/2fCB7qLsk4fndEB
         2gH1MZ1C0pCQbKFWutdugrw6ay5eFUKwH/svMXVlhjQgGMPhERJk8J/ErjBzwix3X4o3
         wmdOWugP08bn7yBUqmHq/1QnwqXLRTFxEI3R09XNS1LXhiSXQERWga2CXQ/DJNl/xo6c
         cwIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142367; x=1796747167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQ7gSuFsJ5BGEV9QS1KAUDxDZhXWbdjDhzVwsnwRLAw=;
        b=UtOHsSBCMlnzlGCvoG1Ja1b6xZmBsH2MzXTPO3EoTUdkRbP7ehv0EnI9Em76Ql1WFp
         9x0jjc6FC5XMJjWkKTK76YawiOz0Lqf5jKwJkbHy08jefppX1XX/hM/iQZEgpUX519ao
         lsnPUFiW4uJaVXvdT2NqC9kuCSvFo5XLAM1UkqnX2B8n/4Z0HbbopiKPL3MyyUfbcS1u
         VMvuJ11qIA9byZxjH08m9wqYqbyjbnU18Z2E6NgK961VtvFIn5kVwbiyWLXC1rOfee8v
         HWNirSGDMGhUKFfBELLMcR0MQhxVFSghPk25tlo5ifhj6MvHOUJvEzpZH7NohlJzvZeM
         Ax2w==
X-Forwarded-Encrypted: i=1; AL+hErEILXrIM5G7tNmdcysgYxoqk/VrueNunh7142NsOPeukK0DcWDuZd0NrX7+TFL6a2ttQhsOVO8+zH7VpuLjJ3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z98wf0ps+2YqrBSB6GOWUImayizI0V7guEi3t+UF+2APMUBAOj5
	mJMsnKRLw51UYzlsSb7uTIFhpYkoSc1mUyo3f1QWtIz0tTHG0j7K8r0F
X-Gm-Gg: AZFdTZdVXkNx4D7Mo6fBVF4O0Fy40hUrt1bqTY+CHfrtx4OB/hdLWp1dvF/QWDI5PNN
	tp05X8VSwbB3J9+hQf1w2bFzklRc4/O4rNQoB2sBV5ApdLDIADlM9hERt3xQ2ELj4BJK6B4EvhT
	aBXOhnhF+aC9JSJxaJbk4BGa+tHYj1kaHOEE0npEZv0Xq+04Huxu3Qor4yb4nskeQHOB0SxXZYQ
	KkXSe/tozbn20VxASZjkpC7v3lQOIqyy9k6lSLo+onwPG4jWV9PQIc+6DYyaBaF0r+mya4R8k7q
	ljIxisdf7F3TZwV0paeZrzhcC1zmZSCaJcG2LtLoIoUDPqM2QazzL1kGUy+LUQFpCIMAMbG372M
	EGXeB0OCttoPU97HMLEEWmVRUXh37D+44ujzd/n9Uo1GktWoPCy4j3xIS5d6AaFtYKA6wW7M/NH
	S7YmHBFJO0vkLw2L5yN2H084OMqur5PQvFlw3wUwcNgF9fUBAUFhtJt3fPNAxputudAQ2kgB7PO
	rMV/PIXrSvJpxssppinLQt64pkTB3/y2uBCHaxw/DkDgPx/3lwUhJxaRucV8z49Fw3D8AZYV0wK
	sGzQj6MxxE7rGvxBq34Ug05xW2Y632QpxPGzsBmRhydb+VEYB5jZO+57itoveyxWwbsHUGXWYZy
	rtHxGaw==
X-Received: by 2002:a05:690e:4803:b0:67d:c29e:944e with SMTP id 956f58d0204a3-67df441f41bmr11187440d50.48.1796142366842;
        Tue, 01 Dec 2026 08:26:06 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921366d853esm320155196d6.27.2026.12.01.08.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:26:06 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 1/3] selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
Date: Tue,  1 Dec 2026 19:25:58 +0300
Message-ID: <20261201162600.42818-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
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

A write through /proc/self/mem into a mapping that is not writable is
performed by the kernel as a forced write.  Since commit
41e8149c8892 ("proc: add config & param to block forcing mem writes")
such a write is refused with -EIO unless the writing task is tracing the
target task, the kernel was built with
CONFIG_PROC_MEM_ALWAYS_FORCE, or it was booted with
proc_mem.force_override=always.  Commit 599bbba5a36f ("proc: make
PROC_MEM_FORCE_PTRACE the Kconfig default") made the refusal the default,
so it is the common case on distribution kernels.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config
for dedicated selftest builds.  That fragment is merged into the kernel
configuration only when it is requested, so it does not cover a test
binary run against a distribution kernel.

Add a helper that reports whether such a write is permitted.  The
permission is a property of the kernel and the calling task, not of the
mapping, so the helper probes a read-only mapping, caches a decisive
answer and takes no protection argument.  A refused forced write
transfers zero bytes and mem_rw() reports it as -EIO; any other
zero-byte remote access reports the same, so -EIO can indicate a refusal
but does not prove one.  Only the two decisive results are cached; an
inconclusive probe returns true and is not cached, leaving a real fault
to fail the test.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/vm_util.c | 47 ++++++++++++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h | 17 ++++++++++
 2 files changed, 64 insertions(+)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..5ccf1e2e7ec9 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1119,3 +1119,50 @@ void shm_limits_prepare(unsigned long length)
 		shmall = val;
 	}
 }
+
+bool proc_mem_force_write_allowed(void)
+{
+	static int allowed = -1;
+	const size_t pagesize = getpagesize();
+	ssize_t ret;
+	char data = 1;
+	char *mem;
+	int fd;
+
+	if (allowed >= 0)
+		return allowed;
+
+	mem = mmap(NULL, pagesize, PROT_READ, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		return true;
+
+	fd = open("/proc/self/mem", O_RDWR);
+	if (fd < 0) {
+		munmap(mem, pagesize);
+		return true;
+	}
+
+	if (lseek(fd, (off_t)(uintptr_t)mem, SEEK_SET) == (off_t)-1) {
+		close(fd);
+		munmap(mem, pagesize);
+		return true;
+	}
+
+	ret = write(fd, &data, 1);
+	if (ret < 0)
+		ret = -errno;
+	close(fd);
+	munmap(mem, pagesize);
+
+	/*
+	 * A refused forced write transfers zero bytes and mem_rw() reports
+	 * that as -EIO, but any other zero-byte remote access reports the
+	 * same.  Cache only the two decisive results and leave anything else
+	 * to the test.
+	 */
+	if (ret != 1 && ret != -EIO)
+		return true;
+
+	allowed = (ret == 1);
+	return allowed;
+}
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index b5d59729d432..0a1af711e0f3 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -68,6 +68,23 @@ static inline void force_read_pages(char *addr, unsigned int nr_pages,
 
 bool detect_huge_zeropage(void);
 
+/*
+ * Whether a write through /proc/self/mem into a mapping that is not
+ * writable is permitted.  The kernel performs such a write as a forced
+ * (FOLL_FORCE) write.  The answer depends on the kernel configuration,
+ * the boot parameters and whether the writing task traces the target,
+ * not on the mapping, so a decisive result is cached after one probe.
+ * This holds for the self probe only: another target or a policy that
+ * could change during the run would not be safe to cache.
+ *
+ * A successful write returns true; -EIO returns false, although -EIO can
+ * also mean another zero-byte remote access and so indicates a refusal
+ * without proving one.  Any other result is inconclusive: the probe
+ * returns true and caches nothing, so the test runs and reports its own
+ * failure instead of skipping.
+ */
+bool proc_mem_force_write_allowed(void);
+
 /*
  * Plan 9 FS has bugs (at least on QEMU) where certain operations fail with
  * ENOENT on unlinked files. See
-- 
2.43.0

