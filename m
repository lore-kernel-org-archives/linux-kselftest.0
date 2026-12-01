Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142365;
	b=Xyk5/XfQKFM/SYmmI4ABA/R/zIE2ReYOUa9GTdiypOvQZYXCbYU79L74+eLRG1s2m0Re
	 CFjsPDakoW4dAR1kg/mv0iv0mKuqdaDRKawOjRy4sJBzc5N6SYg8ljUo5euB28RgHp+HK
	 YkASfNZ2oSrbRQIMcI+f1EtPC/qQcDNj6FiwkuW2zK8vKhAvAFsP7edWkuh6iacpy1Zcz
	 kp3LC5EuitQmoacZOqK2jXckMutC8hYNP9xocFpwFauij7wDRA3DE8s+36ERRuaVN2tz7
	 ILBho+nDtMrQMGsiXYinnjzccor1HnqRVJTrWnA+40H8xaaAhTiJEbvQTr4lSPROpqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S71G/E94CeqiGEE3hDk6NKe+7pLT1nr3vXF78yfhQHY=;
	b=omvBeUY1OpxzI+yV7picRpoVpaJsYHcDvEMRg0XkEny98RDgMVZjZeHtQ9iVPiZ3K34I
	 2G4hMU7ldisV7xjqjh4YbInxN5GzeihqA3Z56BvSxIa7fVqzg2GMVPnPT42R+T+u2MQfk
	 TIYhKUzA2/BdU/YX//C2G2c4AqgkwDuR3ryiNPA5jzShbuAJOgzJ1USyc+/nZhkPv6IfV
	 hJJPtFihRIlWUz3sG5lKueYr2TBwmsHIG2eqeJo0AUy+wiN9mwdfQDI2IDWT2QbqG9Yyp
	 60mxUWlUsQRLYTGLiTEz6GNhmbC7vi01PzWoN+Pw0Yy2opTcMvqi5mWs7cLIVDH6ACQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zkBos/NX";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BF2606A689
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 16:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BF2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkBos/NX
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db6d4054eso13362854d50.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 08:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142364; x=1796747164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S71G/E94CeqiGEE3hDk6NKe+7pLT1nr3vXF78yfhQHY=;
        b=zkBos/NXbXGZYyr53lR6nMDqfqiU0e+4PLdfM5cdYmFVH43nvzv+JAeChInl/uEaHX
         zZVLXoajLd65NmQJZfe4TFDVChn1not2flMq11YzzmhfnFxh1WCrwtB9Zhyn+YJ6CIR4
         Qg12xg3B7qfL3/ATgwzhSKyP1691Iqo+1dlIuuXIL+1eggp3gSSj/ac3YxJHDmhLl8KD
         9oKcGcPCk4S9MYYEFqrvZlhmbJanV4RLg8wmX3RRUFctLhtohBcqmC/Qs8ZooqudEOGL
         FW4dl68V+OdCPRmoidEwXcm/bhAlsnRM+OVhf4g9YpQ4VQ6xxeqf/zx8vWXoFmtaoRDR
         5vCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142364; x=1796747164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S71G/E94CeqiGEE3hDk6NKe+7pLT1nr3vXF78yfhQHY=;
        b=0jqkjd8S91/KnDsoYRczJjajNFdeFo4KxjL4MGoqaSezOySFBbJeqnocVjoFdUdLzo
         QQDP7dZ3LVTdPVIXvgMBwaRc7KYKXY/xX8kzr+DKt8yuAdZruui9eBmYjc7Zc2KYgOna
         DO7BZALtYHD1ZS+zeXk1AmPT5O1bwfOrwwDEm/CtB/KWLQLMkpY0wWkOq+BrEX3mVKQI
         C2a4hI9jLNwDvsKHMbzMem8AW1bCmq9xEnI5oXoyTQlgOl9c2ffDEpfHtv+pWis4ZbdZ
         oeO2LrwtFITSJQx0lD2we3MFGyRC9gwYHd7fKv3EgvGjQjWZZyMYs/XePc/taNHrQShv
         CA+w==
X-Forwarded-Encrypted: i=1; AL+hErEkVrtPecLFjEsDqZbK6mFYzBD1ASi8wkF8DtjlMUuhTlSufc4pBhe9UxuBh/sPUgJd/vrw/U2Hn/yAQkzez7g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oDy4qqYIH0u9KoTG5efJvg8RrE3CeGabrUyS/dLvrdy/Ib8k3
	hpiBhn/aFPz2tLuErM00JfGfCT9z1K7J61ENT5zspslGLOvPEYaNG3FF
X-Gm-Gg: AZFdTZeQYK3bL8ppAY3Qog6PLyXGuusJs0yEuCPECNir78NWZN3KKm5OstIVul4tSj6
	8Px5aNbkbQ6WJ9cMwmvRu4tHfZ6vsD9aOTuj4C27gS8kW4Ymb3zQK3ohLf0v0K91A6+QRuFQJfz
	fKVjUFTAD3QLoO3fkBaRuQEiJdsjq/DqKB+E4VUhXK1K4w9umXhrmsHyeeKsUM4iTsAaBUTbBwP
	x34ZQwB2HDMtY70YnTbZaViJXUR1E872k++abyCsEnouaa84PiogWrsE0xjFJfiK1sUTGmH3VQs
	Sns9BOSD5pDJcpUfft3N0wAJOraQk93eKkMIpNDAEhP3Qac3s02jCyxrclAq82sGRlYQTp/VlZe
	IvJ8P89MZ7mSkZg5E9OrNagQAlsM8MuMzhUn4lJNn4V70CAlMRZJI+V+cmdSt4xAqkulgc7Sutb
	86cg0NRu7VQTeuOmIByJhmAmrTKKymPgoz/XR8EUm1fHTz70ZaaE5Kggh2wt1G6Pwwcbqe8QZMq
	F+IFaLqtUyiUajoQi/hbvVlqJ1xLAgwMeqw43Wyfdz07PCbBFxMX+IhXmt3rIPRtCTPFONKf6qA
	1qGH4Rp0of7gQXV94G63tshQHyF7dr+6oVQViEhhjHq1KqUoj9Tge2TRSblW+1RTDObOzyvDb7C
	ahISr
X-Received: by 2002:a05:690e:1446:b0:67c:8a0:db52 with SMTP id 956f58d0204a3-67ea360cef2mr1922531d50.67.1796142363760;
        Tue, 01 Dec 2026 08:26:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm323914286d6.9.2026.12.01.08.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:26:03 -0800 (PST)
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
Subject: [PATCH v4 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
Date: Tue,  1 Dec 2026 19:25:57 +0300
Message-ID: <20261201162600.42818-1-ndokutovich@gmail.com>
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

A write through /proc/self/mem into a mapping that is not writable is
performed by the kernel as a forced write.  Since commit
41e8149c8892 ("proc: add config & param to block forcing mem writes")
such a write is refused unless the writing task is tracing the target
task, the kernel was built with CONFIG_PROC_MEM_ALWAYS_FORCE, or it was
booted with proc_mem.force_override=always.  Commit
599bbba5a36f ("proc: make PROC_MEM_FORCE_PTRACE the Kconfig default") made
the refusal the default.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") set CONFIG_PROC_MEM_ALWAYS_FORCE=y in mm/config.
That fragment is merged into the kernel configuration only when it is
requested, so a test binary run against a distribution kernel is not
covered, and mkdirty and the ksm PROT_NONE test then report failures
instead of skipping:

    not ok 1 write() failed
    not ok 5 ptrace write failed

The first patch adds a probe to vm_util that reports whether such a write
is permitted.  The permission belongs to the kernel and the calling task,
not to the mapping, so the probe takes no protection argument: it maps one
read-only page and writes a byte through /proc/self/mem.  A refused forced
write copies zero bytes and mem_rw() reports that as -EIO, but any other
zero-byte remote access reports the same, so -EIO can indicate a refusal
without proving one.  Only the two decisive results are cached; anything
else is inconclusive, returns allowed and is not cached, so the test below
still runs and can fail.

This is deliberately not a check of errno on the tests' own write: that
was raised in the April discussion of the mm/config fix, and checking the
result of the operation under test cannot tell a policy refusal from a
failure of the operation itself.  The probe isolates the question, and
the test then either runs unchanged or is skipped at its entry.

Tested with this series on x86_64 against a kernel built from this base
whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot
    mkdirty              pass:3 skip:3 (2 probe skips, 1 no uffd)
    ksm_functional_tests pass:8 skip:2 (test_prot_none, 1 no uffd)

  boot with proc_mem.force_override=always
    mkdirty              pass:5 skip:1 (no uffd)
    ksm_functional_tests pass:9 skip:1 (no uffd)

When the probe causes a skip, the test reports "FOLL_FORCE write got EIO
(CONFIG_PROC_MEM_ALWAYS_FORCE)", and no other test changes its result.  The
name is a hint rather than a diagnosis: a kernel booted with
proc_mem.force_override=never denies the write even when
CONFIG_PROC_MEM_ALWAYS_FORCE is set.

Changes in v4:
 - Extend the skip message to point at CONFIG_PROC_MEM_ALWAYS_FORCE, as Xu
   Xin suggested.

Changes in v3:
 - Reduce the probe to bool proc_mem_force_write_allowed(void), taking no
   protection argument and caching the answer internally, as David
   Hildenbrand asked.
 - Call it at the entry of each affected test instead of caching the result
   in mkdirty's main().


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 ++
 tools/testing/selftests/mm/mkdirty.c          | 10 ++++
 tools/testing/selftests/mm/vm_util.c          | 47 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          | 17 +++++++
 4 files changed, 79 insertions(+)

-- 
2.43.0

