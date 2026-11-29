Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924829;
	b=0TiBq5VgNwazMgGTK70/c/4zGDWx7vXxvlkZrYVmtREmZued0jX9ojM8vjy4q12PHvF7
	 TtpUg0nKzxnYqaxE5IgFsvnj819oIIVO4/21XSOd8TmBh/7Iq1mBPTddpbpAN5HGGULZy
	 syn9dXxo/4zoyWA32HY3SaxkDW6H15HQVMlBF2RmitG+Z0imGTEcflY7u3C7fomqFMP9p
	 7/uT7kAul3NZpGIKg5YPfeBBulRaJXxmBxX3yJ1HN05Q4zW99Izut1eT8wtSvnBF0ttwK
	 x8+kXuDISs7DEdVkP49zE7+YLYrlYmCi4vr8HCjOiUyMoaavnZLaSKxevquqpOZkgNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
	b=itvNgnn046UWEiEdVNbBT6Cic+o5bH7WugMG7r1TYRwHEWtuTW9OKjTuy5HSRL8IW9cy
	 G+nFTb+kXIW4KVSa4dM4GtdwIwIuj7Q9OiUoGxki8JHCzuf9rRH+fwKRsik5cNhDSikZD
	 /bJIFnPP6Zh9LKdNNRBHPjocnhMVcnTgq2ZcOVGjMN8bC+3/Fb7SvjpU7uWYcl7vMYlhG
	 UkCQbYmWcY+jnhh2SowWqKHMXpjV9O4EfH1Tuj55RYMdnwzZkW/NvEl0DVSLKfGStIMBO
	 r4PVc6uipe6ixbt0TJYCEVcfJkC8DurTRzctcHMSKMnzbqnELpGEUsr/R+dSBsiXHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qe0dcMXg;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793E2606A323
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793E2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qe0dcMXg
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9213922de73so69104816d6.1
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924828; x=1796529628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=Qe0dcMXgjre6FWppDbtDwFKc0CM2bWQcyvDHzUY9qXhcjOkRD055EZ2Elqt51en16w
         CELmPJkZ24mQezHr02L84HhR8PyBUfVylwQ9ydsO3lxRx0RUxiZOdghwGPa9e4Nv1GM1
         VBTPmVkTuxh2SSeY/wjIpPj+BwwzekaKbY+EFInVxAoltdDVkpe8XwWi5pztUVW5eG51
         +LU6WHGa/qxSus5jfxqj9wlVThgsf9+wo3UQfMQ8Veh5QpXNKSIdBIao7fxsP0f189L8
         A+cZ4C23CczdGla2bG8E/7JKtNoMiCpvrxaLvy7NNshGc2el74pLrHTCLDZxRTAaxYus
         9hpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924828; x=1796529628;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=dBnZ7DkanB4bONL4ZBJXDu+YbtW218kcoD9QlWYQEhv3KJM/Y0hlrjHV7jDrdxeUDa
         7JawA/lwIbh5tR5B19cNTpfZOUxpRIOfHcHmPmy2r3msMAnJG72xM7wzDbU96v41CuQ7
         uWoFHPknYcSPzBUR5AA3XqwDUNsVZrGT+guaXGz6lxYrmjmrzBuxP9cSttYlVtx6gwTF
         8faCgZXX6G2KPfkSmrRiS+W7DZUAgXBJJFnDmTP6TnC4mNHsSnh4E+FypKkK8YP9xSSs
         p4be2iJVvrd6PJ1sSiJma8as2vmvAVsyMFpvSe8g75/Sln/GC7sP8rkzUFnpwVXoEXpm
         Muww==
X-Forwarded-Encrypted: i=1; AL+hErGHcY5HHPdybvLCi/uUq7qw1olSIkQLEFmvU0MeCgcC4uwNnd2cR48ou8bu/2H97pPGQYtnF2HZMsjmEX/dRm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wyD51XSrcHJIhypwOAR/GxqbmizjORxCaXi3F69IoiW2ZS9rm
	iVBuVfUsNZ94bk7hvmfD/MkDWf5ZW8OKnJLk1mOqw6kAybs18UD8LLS4
X-Gm-Gg: AZFdTZcI6pFQxFxz0fa/bEZ9KbkrSs5e1OqEqng6bUFW3zvCReE0lz2n8e4fsLk+WxP
	Do4I2oZthrmksa2nDzmhS9cWMVery9dKIPUkATU9u2Z/G6wZrc3qnvAF506dqiD9Fbjbj+VVbFO
	XkRXdRUxFQgc3V7ov69YxGz24rxF+3KoabCx6FwZpkmDMi6c70AAM6Wx1vnoKETkTnO6eMaqj6V
	2Zejhd4I5NWNb91j9BJLfJ1Kj3I4xjeCSN8UFk79rL4ZSWOrEgr+jdGnuS6XlfXMWKkC75QPlfH
	EazxNrTbknqlfcRVVSyQaVBbHJtfyD35sSOKkKuo3Rb3EGVR8xUsquodYvix2gynZMelcKyPaVk
	QuVsHDQrA1cKytnhBxtTQBDiy8xqq4lgQ56zcPdgHMWfqRX6CnpVq0MC8OyPzxyaCRXtRvpVdGs
	BidDG67k2AAImuLNAmka6O5Hki1xdnTXUg5u2fe/8XAPdp3riBE6xtEDbjksGEdfbadczACoktZ
	X68Wa7j8/4ZWPRF55+DpOX48VlMkMzexf4dSleblpc8CCdtytVWmo6GGH7ocHPNsgaFDIZxoUQu
	GYAASzjbtiY3nMY+rwbwS8kNdkw3f2I/QhEXdPqwp1/SmRKsZZgovLIslLJ5nMNItg1TkquGvCO
	wW2v/r27mtqHYaQdaODqX4ig6Sw==
X-Received: by 2002:a05:620a:2550:b0:949:70ec:7e98 with SMTP id af79cd13be357-949baa13290mr5530703785a.40.1795924827876;
        Sat, 28 Nov 2026 20:00:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm2190843985a.3.2026.11.28.20.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:27 -0800 (PST)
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
Subject: [PATCH 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
Date: Sun, 29 Nov 2026 07:00:22 +0300
Message-ID: <20261129040025.37113-1-ndokutovich@gmail.com>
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
is permitted.  The kernel reports a refused forced write as -EIO, because
the transfer copies zero bytes and mem_rw() maps that to -EIO.  The same
error also covers any other zero-byte remote access, so the probe treats
-EIO as a refusal but returns a distinct value for every other outcome:
the tests skip only on -EIO, and once the probe is allowed a real fault in
the test below still fails.

This is deliberately not a check of errno on the tests' own write: that
was raised in the April discussion of the mm/config fix, and checking the
result of the operation under test cannot tell a policy refusal from a
failure of the operation itself.  The probe isolates the question, and
the test then either runs unchanged or is skipped at its entry.

Tested on x86_64 with a kernel built from this base whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot
    mkdirty              pass:3 skip:3 (2 EIO from the probe, 1 no uffd)
    ksm_functional_tests pass:8 skip:2 (test_prot_none, 1 no uffd)

  boot with proc_mem.force_override=always
    mkdirty              pass:5 skip:1 (no uffd)
    ksm_functional_tests pass:9 skip:1 (no uffd)

When the probe causes a skip, it is reported as "FOLL_FORCE write into
a ... mapping returned EIO", and no other test changes its result.


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 +++
 tools/testing/selftests/mm/mkdirty.c          | 13 ++++++
 tools/testing/selftests/mm/vm_util.c          | 42 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          | 16 +++++++
 4 files changed, 76 insertions(+)

-- 
2.43.0

