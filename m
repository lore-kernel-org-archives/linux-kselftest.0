Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318127;
	b=kzDbPiC+HcXze3E6BVWRtGkd5vqP3zJgyD/B3s+TVfDm8XzkKgQNaQwxZTghtZ/pXP73
	 ulIANVg8WyuMOaQ6LO8YXAh7P74lgzakI1mCoEdzzG9Ciy/HhzR+pvMJ+PyBI26ewZlct
	 3KM5WlY5sjsALe8B3VWwhWQHtgj/o8z5d9oRg3WO8pWPzjwCpIGkA+JJAZJF7aEhBIEJE
	 5Uyz/KQk1rNkI0EVzGsUUyw7+nfQxzXDwyuWLt9HrDItjxrcSH1zCxojAWEt3dqDIX7R9
	 xV08ZjjJt5j+/5ILRFumjh7MLh0uZZdrg+YggjNBe6tlPmFKbL9R1SFKaLxun3yyPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318127;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=msmUYxZEznEL+Yq8Q+myEilGwi/TjSbfe+kyS8ThB24=;
	b=RmGUQjXKSDgcdkoiHMJGgM99zdd3Dp0yaaBAu3fIxlcAu3ECaKDiOlrIR2MdUK6+/6Mh
	 GW9pCcMn9beCV2ALOIWGAGobNZiwZEHYOYnSEfKQ1Tf/wslQ8uqrBxju7AYkSAIbQkQ8+
	 dDsem/OQBYjFtTPYopEmP1CguJX4JQKr72QWJFSU0K1P7+A8JlxOad19MLilbvMZ3h+vv
	 ZVWjUhL3q3E/M4RnxurUOI9RDaPbOpP7VbsVqSofxgdmPh3CtPY5oDxuUSlTVOVCr/T8t
	 +qLxn7QdgOFThIdtzI1hFPwTHeMxQ0/WZVsp9KrRZ//NolVtJLUEWhK2XpoKrcwNSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFxKVDiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E6E606A32D;
	Thu,  3 Dec 2026 17:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFxKVDiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8741F00896;
	Thu,  3 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318126;
	bh=msmUYxZEznEL+Yq8Q+myEilGwi/TjSbfe+kyS8ThB24=;
	h=From:Subject:Date:To:Cc;
	b=FFxKVDiPHhDUmLhkyMPbmToBLPVtxHZ+8lpaLbRovYPQwe8ccXAgdSp1Hr9ZIFqS1
	 ROU2m013u4voJC69JHNiyk6pSgXKNTcXPTNo5tXN2r7LqTbBayUwCnvsTnFFdeTBj8
	 JZcqnrmyrjmIY1MaGM2ysjTFrmeJXQbUrq2nKIqBHaTkW6uZoPo7xadkfrIFI4IZKz
	 x3LlV0a8FF7mdk02bNxQ7U29B1qqCz3knGpqcrWlpErubTsfrEb2H7diORx+wfWEo2
	 F2Z0dt6xs0bQ+2doePhGkNdJyBUEtbXI5GfdKzxRUrVOaKVKVigYs4/9nfeQvo8+JK
	 EFJwg/a45gw7g==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: [PATCH v2 0/4] userfaultfd: fixes for sashiko reports
Date: Thu, 03 Dec 2026 19:15:20 +0200
Message-Id: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw6CMBBFf4V0bZXyNK78D8OihSmMaGtmgGgI/
 26LezeTnLmP3FUwEAKLS7IKggUZvQuQHRLRDtr1ILELLLI0q1Q40uIbWM7WdpI1Dzh6aY2q81a
 VZQ1GhOCLYHeF3K35Mc/mDu0Um6LDaAZpSLt2iC9P2KM7PTVPQFEfkCdPn33VomLP3wGLkqnUl
 S31uS7yvNDXEcjB4+ipF822bV+sUeRC5wAAAA==
X-Change-ID: 20261202-fixes-uffd-sashiko-fb173c1557eb
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev

These are fixes for userfaultfd bugs reported by sashiko, plus a THP
variant of one of them found while looking at the reports.

The first patch closes a race between closing a userfaultfd and uffd
operations of another userfaultfd of the same mm that can leave a
writable PTE with the uffd marker bit set.

The next two make UFFDIO_MOVE mark moved zero pages and THPs soft-dirty,
like it does for other PTEs and for the huge zero page.

The last one makes uffd-unit-tests free the test context when its setup
fails.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
Changes in v2:
- address sashiko findings in selftest
- Link to v1: https://patch.msgid.link/20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org

---
Mike Rapoport (Microsoft) (4):
      userfaultfd: write-lock the VMA before clearing its uffd state
      userfaultfd: mark zero pages moved by UFFDIO_MOVE soft-dirty
      userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
      selftests/mm: free the test context when uffd_test_ctx_init() fails

 mm/huge_memory.c                         |  1 +
 mm/userfaultfd.c                         |  5 +++++
 tools/testing/selftests/mm/uffd-common.c | 27 +++++++++++++++++++++++----
 3 files changed, 29 insertions(+), 4 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-fixes-uffd-sashiko-fb173c1557eb

--
Sincerely yours,
Mike.

