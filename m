Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510583;
	b=2b3Sl8H1r8RnAshyboiLfQaHKmuGgGERzbga884FmDqqnW5fsBOoGTnOhZjejrdwczTm
	 NXQELaLUYDJsHgcAVoz+go8PhFyoCGl0w9VlhfatL4a/aKMBQVgVce4aonF5NYVo6RoGk
	 QFnx7nJc8HQXbSSUABMHdqSx5JnWWmwmac5UCDibm3pXnxhfcGeYTyFgeZEU20hib7yi8
	 pypVxHsqGJyYS8+ENL9jH3rP9jBLFnAUfKmz+sjTrVGnue7U7fJPoTqF/fbp5NZFjiS7j
	 qeZPUB+15VYWEWDBT5e1iteUOJYQpr3VNSfrhXqTfPzwE4AC1n/L8rqfo0T27WY2ArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510583;
	h=DMARC-Filter:DKIM-Signature:Cc:X-Lms-Return-Path:Date:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:X-Original-From:To:Message-Id:
	 Mime-Version:From:Subject;
	bh=Iy+6tkgyTPsJzuXs+CRWhmdULEHHMsHkbjxtTTA6NRM=;
	b=mpSQOryssagNU5kKdJzX3uOBswlV/wd2P3sg39Lx8XIIWV1vn6Lw/DB1oUhYl4YXqAGz
	 H+rd7JcvHhM0aYKSRrcL6Kkfpt0xGwmXVML2LcxMCuZIjh0cZ+V4umoIgqnx4rmoAFAdT
	 GDuWGTrL6HuHjtysIYPSdYlHD5EWdW4fh/G2SrLac2/19Gpll473jd2ZJwJeHyAh0j/DU
	 nbhjIpOxcHXmfsmhK67eRGhoPr7Mji1D2Q0k/XGsa9npI6F6AJClMvQzCkXgS8d/umi4m
	 +ZJnVOA8tbUQcmIWjEIRxeuqARx4Hrt51pERlcgFbWZgaLeBaVHFWMwzktbg6HAa4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b920WgpZ;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B148606A339
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B148606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b920WgpZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797510578; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Iy+6tkgyTPsJzuXs+CRWhmdULEHHMsHkbjxtTTA6NRM=;
 b=b920WgpZvnEsrZLiuik/04bLMzbh/douUZzBnTGct1JOdPU4f/iGpHUKl3fdCL0w0oUKfr
 vi5kGv7ZaTbgyMWqxpVwaff1FyrXHZZqspJEgja+dj/TqOij2KrABZT/xVwqaF9sQZMg4B
 sDUfHd8kqCXXYZLhT+ldHw0onadPHv/KMXLqbIsEbA1XZGzQUuzlqXlppbVgB8hZaJe5y4
 dnm0IiZ6W/IMguFp0ywTaU1OcJMrleaW6l+lh+MM0o3KwAdLvqFpmGHbCaUDek0Xw605Kq
 f7qkt2ueqcXTchRwzv/Z6W3/j2ledRwYaL2sswaUSnrCU7Y7z+bgkQ5G40hXPA==
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
X-Lms-Return-Path: <lba+26b23d5b0+2641ae+vger.kernel.org+wangliang.w@bytedance.com>
Date: Thu, 17 Dec 2026 20:29:27 +0800
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>
Message-Id: <20261217122929.38361-1-wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: "Wang Liang" <wangliang.w@bytedance.com>
Subject: [PATCH net v2 0/2] vxlan: invalidate cached routes on learned MAC migration

From: "wangliang.w" <wangliang.w@bytedance.com>

Changes in v2:
- Initialize local_ns, a_ns, and b_ns before setup_ns() assigns their
  namespace names indirectly, fixing the three SC2154 warnings reported
  by NIPA. No additional shellcheck suppressions are added.
- The kernel fix in patch 1 is unchanged. Patch 2 changes only the three
  empty namespace-variable initializations; its test flow is unchanged.
- Re-ran the exact requested shellcheck command, bash syntax validation,
  and whitespace checks. Prior runtime/build results are retained.

v1: https://lore.kernel.org/netdev/20261208051402.62287-4-wangliang.w@bytedance.com/
NIPA report: https://netdev-ctrl.bots.linux.dev/logs/build/1235284/15065600/shellcheck/summary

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
- v2: shellcheck -x -e SC2317 -e SC2329 with ShellCheck 0.12.0: pass.
- v2: bash -n and git diff --check: pass.
- The runtime and compiler results below were obtained for v1.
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

For v2, the additional input was the NIPA SC2154 report. The requested
update was to correct the shellcheck warnings and resend the series. LLM
assistance affected the three explicit namespace-variable
initializations, their explanation, and the v2 submission metadata.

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
 .../selftests/net/test_vxlan_fdb_migration.sh | 283 ++++++++++++++++++
 3 files changed, 285 insertions(+)
 create mode 100755 tools/testing/selftests/net/test_vxlan_fdb_migration.sh


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.50.1 (Apple Git-155)
