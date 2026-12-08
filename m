Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706856;
	b=mWWlyoj5ZxlQBIu8uk5DXg1mChMKAslO6Xf3h72stnoDDDtKZloCzU/1aVLZusYbbOHp
	 rDhArlj/p8AcfKp8184qJ6kMypIh1QHuderI8E5U/T/1ff5nkRuSHp32ft2ChBPQYnJ4D
	 PSAYtMR2hgzv9dG0ka/2Ucj4vc3BUtnvdKt5K0dNwtYOxYsmA8Y3sZ4hwVO1IGPZjrNZb
	 JoeSASOiZ+Ia4IVgWWMeaM5/60tkKVlMmLw2B3gPbvY6n7T9+4nxhCrRB047HeGqs8EBa
	 qiXPILBkNvVnTYPNRQfllLJdXoSpkgl9BsyJ1Inok3ADhYIUoEUOUnAq5/pj89w2kPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706856;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:X-Lms-Return-Path:Subject:
	 Message-Id:Mime-Version:Content-Type:Cc:From:To:
	 Content-Transfer-Encoding:Date:X-Original-From;
	bh=XmdUzefB3cggxS/Gne7zoSP5SDBvjmXdk4I9Qn9b65E=;
	b=DN2W2b2dTEN6w25xJWRHUOu90wy1n6oY3/cwOMR71A5V5M/5qyRetRoCZFV3pzLThtW3
	 INpYqFq/RbnRySfV84DYmPZPhaxNQNCYhdDCVhkLyvww8UkvuKNBkUGlvT6Wcsh7hAz6M
	 8gZcc75U+LGTHxm4fiVi6Sf8RhzgjbPi62w8J0VqRZFME4//sOnkaYXPQBL7KnwsFaZFG
	 0etdIYJtzIHBFEtNzmTiHQBVbhR9yVAjCX8CICPed9vzn4piUzbaAqsuzjARFvIZ2jX8y
	 jXHnQ3UKa0/N08hUjAApe8k4f7Ln4U//ZxHWJrB+OyCWZEZSv9FcUH03KsojaKstlHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dC92VsL8;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6EB606A691
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 05:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6EB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=dC92VsL8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796706852; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=XmdUzefB3cggxS/Gne7zoSP5SDBvjmXdk4I9Qn9b65E=;
 b=dC92VsL8t8uWGyAkzfVpDL9lzKd/SOoU53nrQwecpHrKc66WmNSdbpNwWWBsXspNVnnVZG
 AYSvZlFaHyjHF3boeMu5i8jpsjJeWjJ9fLe4FQwgM9I+pSC3gbsZWUs1gat3Q57kK31DcO
 S+1UcmzSuIBW5H2W9qwSkSiFrvKnUFlyJxBdcisMrzmYd3ptlGJKIoCUYUgSHSC+O83u4a
 GzBdvt54bAv1U3BTa6GLadsIu9qVsTe05BWybykx27J+Qa77E1B/uyfgXYA/ttIGR6gNE9
 mAKHTwnJ4kaBcd/oT4RXdGGd1oyXTsHa3JieQp5H7a4/59jlNv5YgjJoswkmNw==
X-Mailer: git-send-email 2.50.1
X-Lms-Return-Path: <lba+26b179222+12489a+vger.kernel.org+wangliang.w@bytedance.com>
Subject: [PATCH net 0/2] vxlan: invalidate cached routes on learned MAC migration
Message-Id: <20261208051402.62287-4-wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
From: "Wang Liang" <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>
Content-Transfer-Encoding: 7bit
Date: Tue,  8 Dec 2026 13:14:03 +0800
X-Original-From: Wang Liang <wangliang.w@bytedance.com>

From: "wangliang.w" <wangliang.w@bytedance.com>

A learned MAC can migrate to another VTEP while its per-CPU destination
cache retains a route to the old VTEP. When the two VTEPs require different
underlay gateways or interfaces, the FDB shows the new destination but
subsequent unicast traffic fails to reach it.

Patch 1 resets the remote destination cache in vxlan_snoop(), matching the
existing reset in vxlan_fdb_replace(). Patch 2 adds a network-namespace
regression test covering IPv4 and IPv6 outer tunnels and both migration
directions after warming caches on two CPUs.

The issue was validated on the upstream base below using two-CPU x86_64
QEMU guests with the same kernel configuration and test initramfs. No
kernel instrumentation or delay injection was used to trigger the bug.
The unpatched kernel passes learning, cache warming and FDB migration,
then fails unicast delivery for both outer families. With the one-line
fix, all 12 checks pass, including migration back to the original VTEP.
The reproducer also fails as expected on a BSK 5.15 host kernel.

Validation:
- GCC 12.2.0 runtime kernel builds with W=1: pass, no compiler warnings.
- Upstream unpatched regression: both outer families fail at delivery.
- Upstream patched regression: all 12 checks pass on CPUs 0 and 1.
- Clang 19.1.7 full allmodconfig with W=1: fails in unchanged Coda code
  due to unused-but-set-variable warnings promoted by WERROR.
- Clang 19.1.7 VXLAN directory under allmodconfig with W=1 and WERROR:
  all four sources compile and the module object links without warnings.
- Clang 19.1.7 full allyesconfig with W=1: fails in the same unchanged
  Coda code due to unused-but-set-variable warnings promoted by WERROR.
- Clang 19.1.7 VXLAN directory under allyesconfig with W=1 and WERROR:
  all four sources compile and built-in.a is assembled without warnings.
- Strict checkpatch with human sign-offs: fix clean; selftest has only the generic
  new-file MAINTAINERS warning. Existing entries cover the new test.
- Both email patches apply with git am and reproduce the final files.

An initial GCC allmodconfig build encountered a pre-existing
-Werror=format-truncation diagnostic in kernel/locking/lockdep_proc.c.
That file is unchanged from the upstream base. Clang 19 allmodconfig
also encounters pre-existing unused-but-set-variable errors in Coda.
These files match the upstream base, and no warnings have been suppressed.
Both Clang full configurations failed in unchanged Coda code. The
focused VXLAN builds passed for CONFIG_VXLAN=m and CONFIG_VXLAN=y,
retaining W=1 and CONFIG_WERROR=y. Whole-kernel build validation remains
limited by these baseline failures; no warnings have been suppressed.

AI assistance and inputs: TRAE provided LLM assistance. The input was a
supplied proposal to invalidate the per-remote VXLAN destination cache
on learned-MAC migration, together with the VXLAN/dst_cache
implementation and existing networking selftests.

Prompt summary for this extended session: review the proposed failure
mechanism and the introducing commit; implement a minimal upstream fix
and a CPU-pinned network-namespace regression test; validate unpatched
and patched kernels on a two-CPU VM; prepare the patch series,
descriptions, and AI-assistance disclosure.

Affected content: the one-line kernel fix, the shell regression test and
Makefile registration, both changelogs, this cover letter, and the local
validation report and test harness. Validation used network namespaces,
mausezahn, taskset, traffic-control ingress counters, QEMU guests,
compiler builds, and checkpatch in validation mode. The observed
outcomes and full-build limitations are listed above.

The human Signed-off-by lines are preserved as the final trailers.
The human submitter retains full responsibility for reviewing the
generated content, confirming GPL-2.0-only compatibility, certifying
the DCO, and defending the submission during review. AI assistance
is disclosed in prose following generated-content.rst. Upstream commit
1e035297ffda ("docs: remove Assisted-by references") removed the
Assisted-by trailer requirement in October 2026.

wangliang.w (2):
  vxlan: reset destination cache on MAC migration
  selftests: net: cover learned VXLAN FDB migration

 drivers/net/vxlan/vxlan_core.c                |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_fdb_migration.sh | 280 ++++++++++++++++++
 3 files changed, 282 insertions(+)
 create mode 100755 tools/testing/selftests/net/test_vxlan_fdb_migration.sh


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.50.1 (Apple Git-155)
