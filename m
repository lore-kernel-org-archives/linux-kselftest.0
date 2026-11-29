Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924845;
	b=vf1IQ2OqKh3KV6hbTg4SH+wSAUJea4fkP/Fzpb/Cf66mTLWJgCmxszuOV+mUyY9bw3ic
	 21pw3z4YWQ3LwkDbF35OvjR9fUpkqarT9+Hw4bYvh8MuspcbYZrmfVl0r5F0r3RUxmggO
	 rg99FozW7l7tkKRl1Eq2HTsQOSBmfZp6GRlbLDHmntNHYDlhSY0otY0JK7RpmBAzvTIAf
	 xQdoEnSICIV6O/YkchH3/RWtUyRZllqbwxaW9sEb+VhG4Wn36ruMHC9R7Dd3G5xdYkeax
	 gaRKW+4EOrLYMgQK93BiZENNauuKmXw2W679T/xGgb1Tp6D+BsbbLVWbzekk9YwmcPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
	b=cVCbxPfobKp9eXQvaqK5E1k6tdZ4M5h3+86tYSVAsW6nES/YSEd/CrWf5/81powV4c3s
	 Hm2GOqfglmlMBizGGnJEghiwiq7Pk3DoLIO1uhFFbj3pVINkjtMKGYyyAiSm3Vt9jpIB0
	 T5hFDAKLy2FtjTsVLyMfLijzP0U2JeM73+zzY8TrU3hd1JNew4v5LloKLifd7dYEXmQqB
	 B85Dl2MUr543GFkV2zVzivTAlsky0n3xcUrjS+0/2EikiC5frl4r9yxMo6U0zJIb87NeR
	 DeaHnqjd1uGo3CbKcXUG6tpH1wgrSZUhMEMvhmGe5A8n8MyyIo6QJU/AXh2hzRQbkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzeUGKX3;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D530606A32A
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D530606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzeUGKX3
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-536717a4d83so78407001cf.2
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 20:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924844; x=1796529644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=WzeUGKX3QFkcKaFjiCit/vYAC5CFuoTM1SJfP1zrnrUMlEpGAaDXD3Zf9NjCj6RZf/
         4WGcTVz4Y2Jyk11V6NYAHJcGDa8yc28RXASr1yiJEUOACezTx53D1vwz1HUGWKkog1ah
         LVF+2sfjTV/a2gG6muR6W5yRdf7ZMnQy8xRUNQ2kczckGjDl/fb/VSFiZpenXR3sfcpV
         ZeegR8L1VjqqETpZ0Osml0X66oVt8vfiksVt5C6F5CtDXTDAGRfspsRzoRiTsOCIy81y
         zTqybsZKMrJ2xqyCWiIQ/hiya6+wW67DLLUSfP1pzMW0uUe6OzUV3e6V0iAJxT7JHtnl
         P59w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924844; x=1796529644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4JZqjSgBAFYKQMgzEoIcRwtGfoj05XHN+eKinR94o/I=;
        b=Gj4wUQQb9RQgyLSQDMdZOwWGc4uLMSgr5pbZdabyTF4ES2AoN8TgQKxhXm4UIbdgEW
         rmSHareEOAptx9YtOz0qvxCcu8sOVEVTrN3rYBoXGgLZzyXUDKYifFDA3MQCXfZE4J2e
         gCPyGtTCtfcrN2nOst0Qri3VLfWNFGCDPmPKE6cEKL+YZBEwbeLpXSojBcklKmbjJbe+
         n/pCBXt9hWDvsTDi4tA4LqlLBVZkJhStdFh3RR856QIvhtzaJMkgX7zUi/WGNSp2MJGB
         sb6EFgiyrZFeVBVaiBWmTbY2nwDxH++7AoLChDWUitNNMl3THEPTmVOP49M34AenfwR4
         vO4A==
X-Forwarded-Encrypted: i=1; AL+hErGc0R4AAXxLPj6Wh4fTrlR9aYs/9OzpP3v3bVH4odNg21dzAT7J1ZLidkl8n3JnxsYBoy5G+U5PuwA0EBOlN+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E3Dk8BAL5+xFJLZSz62n76FDBKbzXgpSawNoQM8A5g2TSsA2g
	bBgIk8OYOYt0+CoCSgS20krYbdabFVHBOQy+OAFkF0f55NhR2xBjisbi
X-Gm-Gg: AZFdTZd8mEPVLHeKagld5q/3WWN+XDq739Z/S7AsdiHK+Fdgigq65fszMXy03oNCsN5
	mJV7ZZG17kCzmaowHApWkoqBBBDh40qyMenxffWq5YcX3UpW2HgxPQIdlJ704DToRd/xOjTB3p8
	6N0P+rH/QRjCuBqZZZkoM2sUU7uLJUPtzQ8xDU6FADWmOQam00hCiEH6aSRW5Xp+PmvM/DMWxi2
	SzCdfKlnro/k7H3mHDtPU+BtfqKwVfeHwPXpsib11z+D/YrxW6sma2WPPwC2HqlTCj1LRjLiR0F
	j7gYGg2pcASqkaOa5gT9uN5q1e2izMGjQ7G5uKHNLeyhKuGYRMtT7hGL6Ymn6gxQngemk0br+dU
	OAiijjVmYEdRCDbJ4NFXkJ1+HBJK5/+v2RgPxP0F9zs7t2pAYfWhkeerykQjO9CMNF4hiIXM/Ye
	PrUlQ37Wua0PVGCHXIvUEvCmxtz3FW3OLIUKx5J9JDjd1I+N4JNGn/cmKXbhuX1cFJPBXD7DBVr
	1tcc3P7L6vWo4au44QEzbbSDkmqB2KUGnCo/tP1q241BkoaLbuAitPKQ8TWjzphRTxplXZHM0jI
	V/BsnI3cQvSYHBjvHvIhPJJ7VYIhpx8+PVQSfYcYJV76rqCpUXRRbeGZmsK4sknxKtK+tiBvA79
	5SWfYV4t8TCP2PBp4YtPMTSZPAA==
X-Received: by 2002:a05:622a:a946:10b0:55d:846e:5b43 with SMTP id d75a77b69052e-55d846e83b4mr402376861cf.42.1795924844248;
        Sat, 28 Nov 2026 20:00:44 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bfe82dsm255511266d6.0.2026.11.28.20.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:00:43 -0800 (PST)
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
Date: Sun, 29 Nov 2026 07:00:38 +0300
Message-ID: <20261129040041.37139-1-ndokutovich@gmail.com>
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

