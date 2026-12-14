Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216972;
	b=BC9NKguxjTH+8lzoe0C89Ukgoi9FNktRFI3fQUf1aADXPo71J89n/gacHnVNx2EWM9Sz
	 oodE3JiDJ892Jz0NVyWlt0ynF7vTs3adV1gtpCDCYONrjx5fuxfARFn19fpjlZGlwFLHt
	 /3HpBs+bSF+Ot+SrQb3l3jh/p4LKhGPu9Rk+LCUA8SVQ6eAtVpWHN682AnFlBOM8P3IsK
	 OW67kHWoOxuFirrmP+wsNFMamck96V/mJF1Vvp800OF2jP0IDOL1LWa1NpqQw3FfwCpze
	 ZdFRhF3oDFWWSpqvHvnKQyBJeYe/Dn3ht+ueCQqaJ1+Htatx+nVWlvrzi19fZH1r0jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216972;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AZf8KcPBH0sRT7CgD5ZKbDYWLvgnp1mQoqG98F5j28U=;
	b=tiPHAWbmHbiYuBuC5LzhQ8Jg0Z+ohbLhZvVe5IE43xxCvc/ch8uBGSczseYzZkp8VgHm
	 0MXfdQ3vEmUjOYwf48kO8XBvvRmEmrB0haR4PSOH4vg9dgysH7r54JG/+cOdMAtEDpcjX
	 rZLGO3CGmoXXxqEAMTB4tX1DcHL5U3gCxpffi/uxBEs6H1bbByBXOf2zbNOvdPbqAm7aT
	 GJUdLymM5ALwpHJsz5WRO1dTk+XCAqds2oN2xPcu4x32AgcM1FgC0lHlrzWbsZE5/R5Gl
	 cJIybGhiOIndkIKcQH46hSvS1flCzZRRwhaCVehjo+NMXz9T/sjU3q7X+fCCfjF08xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0Uzkvnk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB90606A31D;
	Mon, 14 Dec 2026 02:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0Uzkvnk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216972;
	b=ypyHoIkU+jtj3l7pVKKKDGhxVGdyaGIn5XNfn8zEkSeBad4GNzk/ycx0T4GtiHSSEyhY
	 +TJe7bRnwFI6dHL6HJ3H7nYP5wHTl0zdsB02n7u+4Iu5HlE6cJcyd7gf5NGKzyxnbtoWX
	 PsnnQYQLynvtP1sSNcj98fA2TUraxfDvG3ZztupqA0jDwz7d7P2XFKE6dRGNZBpBY0XM6
	 ZipJQoSiwyeu3FIZzoGnPXoJ71emeux6eG+v3uopFmpDL/YdQsIiaddPIxzgrOLaQKxL3
	 0uJzkIL61uGbBJ3sLt5qQU75pLEWFY8D4/FRRQ0q1ppvzUs6PPKKWKGTo2gMHdBxBrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216972;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AZf8KcPBH0sRT7CgD5ZKbDYWLvgnp1mQoqG98F5j28U=;
	b=rRsuP0aJHdOSAWKCVS1mQ0t/PZpvwlY7hI5a91+ItNHqwv5wT4Udn4LlInMHZ1mZeqCz
	 8fTmTxhF4B302BMm+P4Pxto9fL+xxBFuHBtAgAuASpDKbJw7ZwqcN2UDrCBZp76XrpX+J
	 zAQP+YH0LHvCAcxEwN1CbBcXT7ej44v+tFdUrp7Haj+PbUWhXgvBtLGzP8/QQTaaZRyvu
	 3sDMwXjLyrpLTFylbnkyvZLvPue9INnuCAsG+c1w7mroocZv6jbz42g2xbl7WbzdBbdKT
	 odPEmI1CV9jgdgxsqyHqq5dwfl3f8EPwLjovvnIfeR3gtqLEO/hjLa6HFbeVl7uraHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73A7F1F00936;
	Mon, 14 Dec 2026 02:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216972;
	bh=AZf8KcPBH0sRT7CgD5ZKbDYWLvgnp1mQoqG98F5j28U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=N0UzkvnkTJuyYIwGQQWIgwSm5vUfpWzajVk9adbBfYVAK+KOVSvkqgITHife/bDED
	 2CxQE/sSUTRVAKc3zfIJ3IOM7uEIeDFDICi+PGok1kInL+sf8CWxzgyeYzvBTM/Y7T
	 8zMYy/puFPOYsphXT6gHfQ258PtPf4XjQKZjXAZqWJBOmXkx2PcIyIE9HReE0teWho
	 En1Hyrpo469wVMFd30XCCwfBM4rBrpWQZZ2ZdIW77al40xOCyJGHrTzriAIoW5QAKs
	 jaHvHQfkobHQvOMjxxCuEnRnJNcBErf1GDPin2XKRqRX4QdXHgkLywJDUslBK+d3tL
	 cNHrSmnQPF7+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C8FDC53887;
	Mon, 14 Dec 2026 02:56:10 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Subject: [PATCH RFC 00/21] HugeTLB Accounting Selftests
Date: Sun, 13 Dec 2026 18:56:01 -0800
Message-Id: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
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
X-B4-Tracking: v=1; b=H4sIAMFaH2sC/yWMzQrCMBAGX6V8ZwMmUhGvgg/gtXjIrmu6IqnkR
 4TSd2/U4wzMzMiSVDKO3Ywkb806xQZ204FHH4MYvTWG27q9dXZnxhqkPMl45qnGojEYPjCReLL
 ierTwleSun990wOV8wvUvc6WHcPnusCwrbp6+KnsAAAA=
X-Change-ID: 20261213-hugetlb-accounting-c8cbbeab1e25
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
 Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
 Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, 
 Hongfu Li <lihongfu@kylinos.cn>, Jianyue Wu <wujianyue000@gmail.com>, 
 Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 Josef Bacik <josef@toxicpanda.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kaitao Cheng <kaitao.cheng@linux.dev>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, 
 Usama Arif <usama.arif@linux.dev>, Wupeng Ma <mawupeng1@huawei.com>, 
 Zhao Li <enderaoelyther@gmail.com>, Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216969; l=8136;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=X4kickVjhNWiIib5dvuygtirwIe1sByoI2QNKDEcwXQ=;
 b=+vS7fUOofAuGqaOJJmt0nws/3gBDjGNJWQSmmBWnHunwtO1DZR0aEVsWuYiX3UCW+iAjY2Lri
 RTnVkult7fnCWWOPqK9TSeiLWEkZmfn4X5y+GmHmhiKwYcCQ9SQ2wWE
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com

Hi!

There is so much patching going on right now in HugeTLB accounting, and also a
lot of patching stuff others have already patched and is on-list. :)

Not going to add on to the many patches, instead I think we need a bunch of
tests, because:

1. I'm concerned that the whack-a-mole patching might introduce regressions like
   I did in [1], so it's better to have a nice test suite to cover what we
   know. Thanks Karl Mehltretter for pointing out on [1] that there were
   regressions!
2. I think HugeTLB accounting might need some cleanup/refactoring (so it's more
   understandable), and we should capture current use cases so the refactoring
   going to come won't introduce regressions. The refactoring has to be done in
   a way that would be bisectable anyway, so it's good to have a bunch of tests
   to check that.

This RFC is a proposal to collect use cases/code paths, and have them tested
against all the variants of how subpools can be set up (no subpool, min_only,
max_only, both, etc).

In the patches, I've added Suggested-by:s, Link:s and CC:s to recent patches
that inspired the tests.

== Why introduce a userspace model for testing?

A userspace model acts as an independent source of truth across all subpool
variants so each test doesn't have to hand-calculate expected counters at every
step.

The model allows us to compute accounting based on the state (mounts, mappings,
allocations, pins), and issues with racing/retries/rollbacks. We can let a race
happen in the kernel and assert against the model once it settles, without
needing the model itself to simulate the race.

This series does not test HugeTLB accounting races yet though, so [6] from
Aveline looks as if it doesn't patch anything. This series already ~20
patches, I'm taking long enough and I would rather get feedback earlier and
let this start being used to test patches so we could add the race tests
later?

The model also reframes reservations as availability buckets in different places
(system, subpool, resv_map). It's kind of the mathematical complement but it is
imo more understandable, and perhaps later during the kernel-side refactoring we
could move to this?

I can't promise I fully understand all of HugeTLB accounting, so please do
challenge the model. :)

== Test results

Here's the current state of HugeTLB accounting and recent patches:

* Good news: recent patching didn't introduce regressions.
* Bad news: failing tests == bugs

| Patch                                      | passes | failures | splats [8] | regressions |
|--------------------------------------------|--------|----------|------------|-------------|
| baseline                                   | 85     | 14       | 1          | -           |
| + [2] (Chris: min_size= resv leak)         | 87 (1) | 12       | 1          | 0           |
| + [3] (David: restore resv on race)        | 87 (2) | 12       | 1          | 0           |
| + [4] (David: return resv to subpool)      | 88 (3) | 11       | 1          | 0           |
| + [5] (Aveline: serialize subpool release) | 88 (2) | 11       | 1          | 0           |
| + [6] (Aveline: exclude pending charges)   | 88 (2) | 11       | 1          | 0           |
| + [7] (Aveline: fix alloc failure leak)    | 90 (4) | 9        | 1          | 0           |

(1) Fixed min_only and min_and_max private_unreserved_alloc_rollback.
(2) No tests fixed yet: these target race conditions (and atomic-context
    folio_put() in [5]). If people like this testing approach, I can add race
    tests in a follow-up.
(3) Fixed min_and_max shared_unreserved_alloc_rollback.
(4) Fixed max_only and min_and_max unreserved_alloc_global_oom.

To run the tests quickly, boot with hugepagesz=2M hugepages=6 so the default
hugepage pool matches the 6 hugepages used by the tests and avoids shrinking and
regrowing the pool on every test. Enable CONFIG_USERFAULTFD=y to run
shared_unreserved_alloc_rollback (it skips otherwise). Running this on an
unpatched kernel hits the known subpool use-after-free splat/hang described at
[8] and leaves leaked HugeTLB state on some failures, so run tests individually
and reboot the test machine when state is dirty. :)

== Going forward/asks

Given that we're in a patching frenzy now, to make backporting to stable easier,
I think we should go ahead with any fixes and smaller fixes first. My series [9]
will fix some more failures and the splat, but that does involve some
refactoring so if others get to it first, we should probably just patch whatever
we can?

What do people think of this testing setup (userspace model)? Keep going, or in
some other direction?

Patch 1 in this series is a cleanup to allow mm selftests to use min() and
max(), and I think that can merge first.

[1] https://lore.kernel.org/all/20260916-hugetlb-subpool-always-track-used-v3-0-38aae9b5ccdd@google.com/
[2] https://lore.kernel.org/all/20261116-fixes_hugetlb-v2-13-4dd9e94ea9ac@kernel.org/
[3] https://lore.kernel.org/all/20261208-hugetlb_fixes_2-v3-3-c58829b0625c@kernel.org/
[4] https://lore.kernel.org/all/20261208-hugetlb_fixes_2-v3-4-c58829b0625c@kernel.org/
[5] https://lore.kernel.org/all/20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com/
[6] https://lore.kernel.org/all/20261214-mm-hugetlb-subpool-pending-v3-1-a44500af0852@gmail.com/
[7] https://lore.kernel.org/all/20261214-mm-hugetlb-subpool-pending-v3-2-a44500af0852@gmail.com/
[8] https://lore.kernel.org/all/566ddeb4.2ad04.1a202302fe1.Coremail.xuhx@hust.edu.cn/

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
Ackerley Tng (20):
      selftests/mm: add basic HugeTLB reservation accounting test
      selftests/mm: add HugeTLB reservation extension and teardown test
      selftests/mm: add partial unreserve HugeTLB accounting test
      selftests/mm: add subpool reservation OOM HugeTLB accounting test
      selftests/mm: add basic reserved allocation and free HugeTLB test
      selftests/mm: add reserved allocation above floor HugeTLB test
      selftests/mm: add mixed allocated and reserved teardown HugeTLB test
      selftests/mm: add partial truncate with allocated pages HugeTLB test
      selftests/mm: add basic unreserved allocation and free HugeTLB test
      selftests/mm: add unreserved allocation above floor HugeTLB test
      selftests/mm: add partial free of unreserved HugeTLB allocation test
      selftests/mm: add unreserved allocation OOM HugeTLB test
      selftests/mm: add global-OOM unreserved allocation HugeTLB test
      selftests/mm: add basic HugeTLB page pin and unpin test
      selftests/mm: add HugeTLB page pin outliving file close test
      selftests/mm: add page pinning outliving unmount HugeTLB test
      selftests/mm: add unallocate-to-reserve HugeTLB test
      selftests/mm: add pinned unallocate-to-reserve HugeTLB test
      selftests/mm: add private unreserved allocation rollback HugeTLB test
      selftests/mm: add shared unreserved allocation rollback HugeTLB test

Lisa Wang (1):
      selftests/mm: add tools/include to CFLAGS and clean up pkey u64 types

 tools/testing/selftests/mm/Makefile                |    6 +-
 .../selftests/mm/hugetlb_accounting_kernel.c       |  539 ++++++++++
 .../selftests/mm/hugetlb_accounting_kernel.h       |   72 ++
 .../selftests/mm/hugetlb_accounting_model.h        |  593 +++++++++++
 .../testing/selftests/mm/hugetlb_accounting_test.c | 1111 ++++++++++++++++++++
 tools/testing/selftests/mm/pkey-arm64.h            |    4 +-
 tools/testing/selftests/mm/pkey-helpers.h          |   15 +-
 tools/testing/selftests/mm/pkey-powerpc.h          |    4 +-
 tools/testing/selftests/mm/pkey-x86.h              |    2 +-
 tools/testing/selftests/mm/protection_keys.c       |   64 +-
 tools/testing/selftests/mm/run_vmtests.sh          |    1 +
 11 files changed, 2363 insertions(+), 48 deletions(-)
---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261213-hugetlb-accounting-c8cbbeab1e25

Best regards,
--  
Ackerley Tng <ackerleytng@google.com>


