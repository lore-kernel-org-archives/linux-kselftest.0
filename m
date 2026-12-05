Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468157;
	b=DPiDmbaajb+aZifbmmcMTulM+F01RlvUw8j5tWSGrMs9u+7TF9Lf7PxzCoei+vYCQnCj
	 wpdzcwpmxxfwjZZC5APYCcFq1FnOGtHbSoMj/Hd1ys6RmGDe4WHub9MS2xOxdJZAtcXgc
	 w47E3d+PndNLiIqPlP+JJ7zglZILnJ6pCKBtpuKTGHm9YqpjyvmZavTFOqdpBwXRG3b1z
	 Ex68jB15FDnd0XDwvOEpDLQmkhp8GI/f5lPuP6OjEFXePLsL39V8/MCAWHIRrw9KsZo69
	 c4YjpdKNIzqEfqn47SanOgQEuUPfeMU5ev5KYs7Ksoik3DUuAB1KAtPMDW5u9gsancw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
	b=Bt29KwGMT2N9jOmhWoxu5v0wtzbXmq93mXQxmYbxkD30CLIzEQTcMKmdz40JkaYD+AcR
	 izY2eDaluV4Q4ERpzoVXjHb5fek+whuk+U7YKNa3mL0R0MNZN7Mry9JRxOgrmMnovi+nt
	 RI17boyUHa/L6BUcNR56ysgvyPc79+GBSfJXiJmnTif8KnoTEzdhV+tvZV7XpvCRqMDXw
	 UPSaeSjRJQW0lUPBpUdmBHs8ce+WfYKNhVx289c7ooi1Tbm1IAh+PBiHfkmFNxoqVd1VK
	 MkN3+v+BlLVz9qDhry3hXquBxlRFFegMJuPD7zd34nmCk8YO2Tu60xrxvW1Mnd9lvjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz9hbG1p;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AA5606A32F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 10:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28AA5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz9hbG1p
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so2538965eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 02:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468156; x=1797072956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=vz9hbG1pmEsagRg0Zls4E+ICieQaM10YAkT0osdBmazpLHMTvs2inRnahGgWYtaIVw
         AAZFbh2bIJbZMUerPMGp5OdstKzGlMhomnDWnnoiyy12ERlgq6NX1YU8zQG686WriWmL
         /WQBXZ+ntUcytSuTt/F+TXCXkMPZmkNNKfhKvOsZT8FjPJ6FrcSri/rxR32SdGygY1Zk
         rQ81NN9l1Fmp1M6Jvclxkd+gRL2PmGzeBSgaLok/jUxtaePW9C/oTutJ/m9id9sCR4Uh
         hPNL1uqQvIA4MeweIrCpPfGPVc8NDgy/vatoq0XThHRp0U1qHlzqYzMX4BjLjZ+E/kK7
         qmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468156; x=1797072956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQK/Tfb/SLXbbavTjIYFSWU7QEhkW9fXeE5pwc72QEk=;
        b=GdlU/W2yF/5GvOfTSx/Vt7rO3B+NHKP5vGOSv95uihXzKVLyGfYAm8mcMXf296ANsk
         ZX3/AtIDiJoCMudGIdW9bPBA9ngDmumBbEvw8DPhGyuQBRBZPK2K44RZoV4jOT/1C+S2
         6+jT0UtaB4f2ie7T2WmdHwLfq6rwmcTRWXMq3dxxhtlBJ6tANh9k0pzCeDIQm9fYE82D
         zxuj4WsJHG/JKYvtbV+ab4lxVGwGRvjdAXNwDytrifuavkMY2p3IRxLl+lSzOVqujB46
         2uxzG1cq4a+yr5S70mMEqTRA0ohQ8bgTt0UqYYJbOxWnUrhAyeQIa+M9Wn6IqKc7rbpl
         UM1g==
X-Forwarded-Encrypted: i=1; AL+hErFFzmJcVH21pt0Lkn7AxBBCl7XrE5Ijr1gL4pmstHTD9IaBn1RV0Bhef2lISEVsBbiyWJa4dwW5upLiH8UPOwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwrCLYbX5zT5PzxD0jE7xhjzSb8d53jkRvNsHL1QXIrK7lTp/3
	/Or9PUi5mhL0/V8Tp8LA0YyGLQCqJ7Joc+5XQ19cDhpQ6BLOv9nJ7h82
X-Gm-Gg: AZFdTZcwPZ288A9WC8OlmwXRs16e2aJow5edtcNeBWbMdo0PBtDklBrpMEd/vlegdgJ
	iJPVMbW/ir5SkPgMF4CsV2Kypa80coK4e94XshE3+zl1OgiNEtKt7pM8jEasgUxxKh3jTWwTL5M
	HS1WvNXR9RigJJuB7WF/NKjDRbyaOh9QDMF81pYicVDGjSuzIZWeqCNwXLD52yNY9N8HltmRbXB
	MUBO8ufZwXgtxx4b+TnAAbL2wK5uHs/atzMHDWEqoenF0V8Cr66mAlmEGEsVqYPN557lOYKATd/
	Z4C9xsfJ3XPhtjkk5bjxtvpCo7VJ9VG9/CVjR+eDaV3C0hGFsJ0RvZhfqi53MlidawqYcLWmIuc
	NlFK77gV7TTFSEBK72S07X+2Azl+8/QmjvkqmEGveMEagBZvkOXJ/nc3pd8ygr7p3KgiaqlOU3P
	vuLWYld+8LVStkIBnLepjjdHc1MKDsfi4KjrC1BPI2pXLi6IsNR/S6O/ti4oxj7nWLEney14zpW
	1H9xrMFUPChXpKTivJu5Lk6g+tk+JShRJnWsN7nTTKiueqY3xCF15A2L54YoeYREVpR8sW5VOf3
	sdC01+zl1oKdI26YBe0fe9fmSOdFEsTGm0j3cshKo/Aw8mli1GxQWqvEH03AlJ6/7GQEsFuUcOG
	HExa3NvtAggs=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr4326726eec.0.1796468155986;
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm18084565eec.26.2026.12.05.02.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:55:55 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Kees Cook <kees@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Florent Revest <revest@chromium.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] exec: don't honor PT_GNU_STACK PF_X under MDWE
Date: Sat,  5 Dec 2026 10:55:45 +0000
Message-ID: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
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

Under MDWE, a program whose PT_GNU_STACK has PF_X still gets a writable
and executable stack at execve(). Patch 1 drops VM_EXEC there, and
patch 2 adds a test.

Failing the exec is the other choice, and the one Kees Cook suggested
for such programs on the RFC that led to MDWE [1]. I chose to drop
VM_EXEC because the marking can be an accident, and today such a
program runs under MDWE unless it creates threads with glibc. The cost
is that a program that runs code from its stack gets SIGSEGV instead of
failing to start. I can switch to failing the exec.

Patch 1 leaves the arch default alone, so a program without
PT_GNU_STACK can still get an executable stack where that is the
default. "mm/vma: make brk mappings non-executable under MDWE" [2] in
mm-unstable drops VM_EXEC for brk() in that case too. I can do the same
for the stack.

Tested on mm-unstable in an x86_64 KVM guest: under MDWE, the stack of
a -z execstack program goes from rwxp to rw-p, and the new test cases
under MDWE fail without patch 1 and pass with it.

[1] https://lore.kernel.org/all/202204200952.F2B1F58D6B@keescook/
[2] https://patch.msgid.link/20261121-some-more-ai-fixes-v1-7-236e925d9b64@kernel.org

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

Hang Zhengyang (2):
  exec: don't honor PT_GNU_STACK PF_X under MDWE
  selftests/mm: test exec of a PT_GNU_STACK PF_X program under MDWE

 fs/exec.c                                   | 17 ++++++--
 tools/testing/selftests/mm/Makefile         |  3 ++
 tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
 tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
 4 files changed, 103 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c


base-commit: 2d2d9f22c9c7ae457ba93480ba82ebf57cbf0df8
-- 
2.53.0

