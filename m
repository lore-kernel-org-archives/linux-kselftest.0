Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152608;
	b=c7WTAMfhIUAjF/DVIkGYHIZKvlB9UCZdW6mZwUWe3ec7mkeQb0IGNzZkuXKNNMLNGGdu
	 Kzwe1qOfJ0sfD7KaxIxpdhIE8GUVaK2ERWjYBaULGkUNktsi9AQIAC7pbFRHVQ0foMpVK
	 I+AKeVjcR9z9D5ZuesMjmzI4Qmb0MiJhoCUMMrDPE3y24cSwVFdfmUuZIc+iUzE1Maji/
	 YMw4NyeOwjKwj0c9NJIElXYKinHu6ditJLEotpmPhzbkPkumuF4OadNf62BhzoVT3dhTq
	 hsOiZXJKYb6w+nlIfrrOmPzIBPXz1jM9nZiE+7Cm2ppV1q3K1bUGDcmPjV/X+tn+iTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
	b=tLH10ju5qB0sdcErQ0HOhN84GDrR9oeprQCEEHTJlswW/BoOXqxeKscrbSpMKKj7VvOg
	 5g3jkMoQHRPsGmu88tIZaqF6rkDghqiNe6QBwDikXy6Vf49+Te4A/9+7Rldm7wbgv/f7n
	 ztx4ywP0U9zhgpkQpSYr+3cylspuiWWsUfoeQwfJxWOgHJYfaNpY7IwhsFBVUwZ50569d
	 SO42DkXvFevkWJMDhOXJrZQI5CRo19oNfWSsOy6JjsVT660EtL15kD6e1ZCM3iSE3pbPU
	 GOViRybeR8orw22R2TJtlQTxgPGl4YA4bCeGI1kFx9okdQKDimeKzAOzPG50kOorYeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKI9FWi2;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D2C606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 19:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKI9FWi2
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67daffde88dso7349641d50.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 11:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152607; x=1796757407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
        b=rKI9FWi2kbL0Jlf/GExpvgT5zaKf0A0z0+SCAgGhNccu9ZBBb7CbHwloCxEYoZcrWU
         jH5v8iWAWTIGz9safRi6fXBp24hZkfhsfj6viFV2Xpm1bUcF2Nm/Gpotois4pIIdIjVl
         kqvBlBVS37cRVjulaP+klsjCzUIjRe/pttXOBs2rQdE39BBhMJJIhXKkkCYCFYASl8vG
         h9rhwFi4s80t3EVCtYgIhKwXoYkYfAaNqUAAGUCYVef9qjy9nKoXh+ncGY+ajxwsyYZk
         MoaK7ifslOjkZ95ijsyk78OJ97M+7P3KiFGyav/ddSCbK1aRNAALyJH0KJ3Qk5dOuuxb
         RTeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152607; x=1796757407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6p82Eq45aBAraJ/oVOisM5DFNHCqZ7wab63z7lnKH8Y=;
        b=1QNZ8a1H27vd1kfdbQNBVINROHFMPLVubncXVxHsWb8mMJbWrTDcudoyeqs+0WyHdg
         1ARVO9NqAXScBvGt7qZTlEX/uPBW6GwAajq9nZJLUvBOIdy1qv5QTtO0NaunVCx5gEoc
         aXDSlnrsd8i5Kt9teFZNGcyixvWjT6CUM0ix0XgOIE27ktRQh64BssLDmz651lUPfulg
         RVqBcOLS3wD7BwPHAeiEa4JlSabGqkRHpBnqcsnPwrYq/OOKema+C+1mtQyM0bqJWp6n
         3ZdcYB2ZO1Nu1z2wjkHlC9VjT994sa0257qBwvsB+pTQjw6y/fOca1sCES7iqEEUPXS2
         ++6Q==
X-Forwarded-Encrypted: i=1; AL+hErHedkjFUVkr0KXI/OULoFoQNEZradoENOda+qxtgyWZbe6oGEa8YXxAryV475E7fZXxRdENPn5MXOYEd9Y3Zls=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z6eVeUix0EiVvOEqZBZ9NjQ2dSbpi8QJKFkMAgmDwXR0Qwvue
	z5z6MC/Nw30wrXLBMSY1YmpdperfC5sFzcflJclv7QDcRQtwnkgoI2WO
X-Gm-Gg: AZFdTZcz9rsQ8a1gkqxppB3hy0yo4rhui8rlJYyv9UBsEV+oGD4UNPjJl0uF4Xkw5OP
	w1Z2PhAGnKftLBYgLO+2yrrBtfqK5C/oZJjjif4HymmgkkbStoixCqCpqBn4Q0a6WaAoGVOFHAK
	nvuTL9FHsCncGug8jgayM/IMApp0fvYzmKZgZ4Ra+5st4mie0sQ3RRoVdTe+uMcbfDj0rjSyzYy
	lKgO+mvdqiXisyroQXMQOOON++REbkFgjNWtIK1wvMIC2dkTNbh97pleQzetoIhpphUI7ZrQw28
	sCtioVrnrbfqBEJRpI/6NXm6gGsAxv80B+A0AQdOPdWNrgsN7pQ7nqZzr1VmyODKCbqvQLiqMyh
	mxrM0TCBMghMC3i+vpswubCDbPObqm1sGfuS5bBAl0VdvyTQJAhK6TrTKqOiqIEG3NQoXBiTvDJ
	dzI92ZVbdkUSLhO4UGh7HDYU+PIFQ3Ns6KNg4erhiyLx+v9tBG+qcC4AuGYqnCCXWifaa2vUnva
	tWf1hVF2L1DnwU4AmBPR9mNODdL+2gWPh5p61k76hP+PdHgN00fJFYIxwYvGLPCJVxfrQysle8u
	uSTUTd19crNd5egeSfWwnm4iw4jwB3tsufXlmu015g47mTYxpbdMuvL2qrgLBSVkMcQYnjIwaXj
	7kJ8fb3WPYm1LAmt1B0ECFJMsAQ==
X-Received: by 2002:a05:690e:4501:20b0:67d:a224:6beb with SMTP id 956f58d0204a3-67df4454dbbmr9381804d50.61.1796152606915;
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a5a201ec4sm185919185a.26.2026.12.01.11.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:16:46 -0800 (PST)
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
Subject: [PATCH v5 0/3] selftests/mm: skip tests when FOLL_FORCE writes are not available
Date: Tue,  1 Dec 2026 22:16:40 +0300
Message-ID: <20261201191644.44219-1-ndokutovich@gmail.com>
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

A write through /proc/self/mem into a mapping that is not writable needs
FOLL_FORCE, which CONFIG_PROC_MEM_FORCE_PTRACE only grants to a caller that
traces the target.  mkdirty and the ksm PROT_NONE test then fail instead of
skipping on a distribution kernel:

    not ok 1 write() failed
    not ok 5 ptrace write failed

Add a probe that performs the same write on a scratch mapping, and skip the
affected tests when it does not succeed.  mm/config already asks for
CONFIG_PROC_MEM_ALWAYS_FORCE=y for harness runs; this covers binaries run
on kernels built without it.

Tested on x86_64 with a kernel whose .config has
CONFIG_PROC_MEM_FORCE_PTRACE=y, CONFIG_CHECKPOINT_RESTORE=n,
CONFIG_USERFAULTFD=n, CONFIG_KSM=y:

  default boot                        mkdirty pass:3 skip:3
                                      ksm     pass:8 skip:2
  proc_mem.force_override=always      mkdirty pass:5 skip:1
                                      ksm     pass:9 skip:1

Changes in v5 (relative to v3; v4 was retracted):
 - Drop the inconclusive branch; the probe returns a plain bool.
 - Shorten the comment and the commit messages.
 - Skip with "FOLL_FORCE write not available".


Nikolai Dokutovich (3):
  selftests/mm: add a probe for FOLL_FORCE writes through /proc/self/mem
  selftests/mm: skip the mkdirty ptrace write tests without FOLL_FORCE
  selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE

 .../selftests/mm/ksm_functional_tests.c       |  5 ++++
 tools/testing/selftests/mm/mkdirty.c          | 10 +++++++
 tools/testing/selftests/mm/vm_util.c          | 29 +++++++++++++++++++
 tools/testing/selftests/mm/vm_util.h          |  8 +++++
 4 files changed, 52 insertions(+)

-- 
2.43.0

