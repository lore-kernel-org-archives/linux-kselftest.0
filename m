Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997179;
	b=JW7G5Ptae1Y+9fgTizBKwya9f2ESQ/QTgfUTtCyZ7aXeq6o+c5xbUKyyzQG+B2K7YQB2
	 JPVwIgnk9KzpwWuDJmDS5K9OU91goTQuzEAuMtsRx3cK9YC6xRENn4VRED+QUHpNtEAgk
	 Bfitzsaj1iXctv4hRmZC1X7rJrr2nAXeCXe1pXHDNYtFeNIoFL9l7WWfpEmKsFzwIiYCU
	 I8WTjDHt2txu6nIbwJHZCEt3sv3XM9pcwGpMqWw6HXWabVO0FYtm+EQ1jpamg+DtmF3e2
	 9+Na9nS0GxuLKBXLDUkIREn8cvFSm4nLBEQsWUnvlCgQOmLhoCoNdKHgpEWSKeGG3fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
	b=f4QkLtWocLqpAaDn3v1srOtAvqVuuBj/+4UWc8wg2XIb+F6BhnQw2RmDGhSA2NN2a4O4
	 uwt0aseUjahrX0fDQf5CZo15IHMoz6ag0tqEnDal58xB5dvVWmwzNIFyG9UQ+EE2jBtWc
	 Yi54QElG79X4KEkntmaKYf7AK4HtqrsdLolwmG1OW2hxKQpWNMFzjbDqqWXdNpKIamRRK
	 CM6TlmntERik0hMmdLpMAICYO9Q7W9fdVg9Qo1RCFkhiLEhgixN5YQblzUr9VFudUbqes
	 mRTxLP9mmE/2txSuff9t+LgC67glkPLMlD6tG78t0z+rqHcs3GaP3nBgst4hJ3ur7sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W9R9oG9z;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696FA606A336
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696FA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=W9R9oG9z
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so987932b3a.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997178; x=1798601978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=W9R9oG9zdEjMoLtc15SMFdy0sh2qvluHNqU2ytxgUX9pLGBiKumZhMOGKSAUUZ2tNq
         x22U0e9LFvHIQ7XhkJKf/6202h7ocT57FVM20UPJegr5Y2pjnOpg3smbvqvrjH3Yisil
         h5EVb8ohJgZeAtUcWAV6FJ+8EaYpPhWmJENNAA+HY+av7LQdTXc4ToVxiJBysr6rTAHi
         +qO5KLu0x5E43CRhnZEMEk2l5FgtRDDRouUfV7kH8vlwjccy/8NjhCPR9xtf9+qXj1+5
         B9vaWTBGQluOmzTocGDmi3uXzFhgrCCebKlUx9nApHng7fPie6YUb68AP2Ein/u0n4ma
         navw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997178; x=1798601978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=zP3sd9u7voXLwvuZMU7YE4dNqIv3dSBAzGSGEvVHWLelqaQkq6lvNqmgBrgbLMnT5D
         tFJZFInqSSjez4J3xgve5ZmP/ryfHk5s3YDkLWGrajD+/F1wG/7adFffSG5Kmx/7c14N
         TVenhTo9G58t3NcTDaZxj+pSmdN7poLKIQRq9n8ImkoF9q1WkyyWXuv2igpEHJEj91L6
         bcDFQOyL8FqQRu7Wcj1EZS7F6UwNtp3F8UiOczAsf1UZ+ot+JygFe8DxwriyLjCW7q7X
         QsSQtBBLVTFxxPXNcc7WjAB6o5IDaX/+FbLRpiQqXiniBzxHVLcwBv7dx/eRbepTf/K9
         ikMw==
X-Forwarded-Encrypted: i=1; AL+hErFWKXJZdractGVj5hyf3s6ZNtqIATGAAzqxcwMgmg6xzHULuz3SzrTBgKpYF9IQtWNQaYEUBCWpxHXBLDQfJ1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV7VkNtCH+X8bp3+Fbv+9mNwhhXeqndKo66HHCNM4UeXovMnmJ
	pVvSsI6wroxYmDFZ1c1hAzvXrIwH19xjD5ZBshyBHGkwVStpJ7Y3LgLkkZXjMGJpU7s=
X-Gm-Gg: AZFdTZc3OE+O0f46+mjDLesucJtcGRy/w5bmt8fx+Ut9VZaT3ad903F31R8wf2Y5QwC
	5tbVhdsUM2CKkRCTBmgXiW44nr2SiytUQDq++T8bJfCQBYcWII368RJeDvhLxKDok2nGl3wtEk1
	Or7jgikRKN+j7O1Vlg8SytaHhKM57V6lhq40WSx8fwMntxi7rALTaoWLeX1e3G2Jk11wClIm+fV
	FSiNdEpWm9LjmnDRqG38dvUG5GNgFoXTlwE+tcMAnNbPHt9Za4LUhQi9myFCEnWYLWnfW0jyu2H
	hYrQau96tB0xUug01N4dy08ShJAXBzvD5pAhCR6nppUvRZo2//Yy166l6x4wa7zafv2Li27oCbT
	ZLwdS734dbYbFiNTNIJJgqGSwRVgjXTaQbEhTWY4K+iLR+HmbdaOs/XA+FxhxWwJn2LcxUplD3m
	GA1yifDNmmtgq8xeDnEX/QcaDEswlOxP6u8iifNLMBNEM7P6EzB/CZ9a6tmxHVn7Nf+0oAiQ6G2
	vsO0UafZtYVmmMWgXC/waO91B6+yY/coQD9SWjLb43kcfQchK8ctd2++8rqe9FjPNQqPP8qpDf4
	MDTegc1QFwMOSmPxJxbwJoAvTergJbTFdcCxC2KoA5AQLkpCNxziAnTv2CvTfjqZ6MJJGDfY+hr
	orab3NRUslDWvYXIxEvgZveVyech5ELAjWw==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f274e02541mr3651300b3a.28.1797997177668;
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 00/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:55 +0800
Message-Id: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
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

This series lets resctrl control groups select named allocation policies.
Multiple groups can use the same resource settings while retaining
independent task and CPU assignments and monitoring.

Motivation
----------

Resctrl normally uses the same ID to identify a control group and index
its hardware allocation settings. Consider an MPAM controller that
accepts 256 request PARTIDs and has 32 internal entries. Giving each
group its own entry limits the number of groups to 32, even when several
groups need identical settings. PARTID narrowing lets those groups
retain distinct request IDs and share an internal entry.

From RFC v1 to v2
-----------------

RFC v1 separated group IDs from hardware entries. A group could use a
private entry on a controller it configured and the default entry on
another controller. Each explicit allocation still used a private
entry on the affected controller. [1]

Ben Horgan pointed out that allocating an entry on a write to the
existing schemata file could make that write fail when entries ran out.
He proposed exposing the settings separately and letting users choose
which groups share them. V2 introduces an opt-in interface for that
choice. [2]

[1] https://lore.kernel.org/all/20261130022929.71748-1-cuiyunhui@bytedance.com/
[2] https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/

Named allocation policies
-------------------------

The -o policy mount option exposes named policies under policies/ and
groups that select them under policy_groups/. A policy uses the
existing schemata format. A group can select several policies, with each
resource and domain pair specified by at most one selected policy.

    /sys/fs/resctrl (-o policy)
    |
    +-- policies/
    |   +-- cache/schemata           L3:1=f;2=f
    |   `-- bandwidth/schemata       MB:0=60
    |
    +-- policy_groups/
    |   +-- g1/policy                cache bandwidth
    |   `-- g2/policy                cache
    |
    `-- ordinary/schemata            per-group settings

Editing cache updates both groups. Editing bandwidth updates only g1.
Omitted settings use the defaults. A group can clear its selection by
writing "default" to its policy file.

Ordinary groups continue to configure their own allocations through
schemata. Selecting policies or editing a policy in use can return
ENOSPC if the operation requires a free hardware entry.

Architecture support
--------------------

On hardware with direct indexing, each group gets its effective
settings at its own CLOSID.

On Arm MPAM, an MSC shares its request-to-internal PARTID mapping table
across its narrowing RISs. A resource component can span multiple
MSCs, which must use the same internal index for that component. The
driver groups the linked components and MSCs into a policy scope.
Each scope selects its internal index independently.

The diagram follows g1's request PARTID across the two L3 domains in
the example. MSC A and MSC B use entry 7 in scope A. MSC C uses entry 5
in scope B.

                       g1 (request PARTID 32)
                                    |
                   +----------------+----------------+
                   v                                 v
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +
    : Scope A (L3 domain 1)       :   : Scope B (L3 domain 2)       :
    : MSC A   32 -> 7             :   : MSC C   32 -> 5             :
    :   +-- RIS 0                 :   :   `-- RIS 0                 :
    :   `-- RIS 1                 :   :                             :
    : MSC B   32 -> 7             :   :                             :
    :   `-- RIS 0                 :   :                             :
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +

Where g1 and g2 have identical effective settings within a scope,
their request PARTIDs can select the same entry. Editing their shared
cache policy can update both groups' mappings. The driver prepares
the entries and saves the affected mappings before changing them.
It verifies the writes before publishing the new bindings and attempts
to restore the previous mappings if a write fails.

RISC-V CBQRI controllers with RCID mapping could use the same resctrl
interface in a follow-up.

Reviews and feedback are welcome.

Yunhui Cui (25):
  resctrl: Prepare CLOSID selection for policy groups
  resctrl: Introduce named allocation policies
  resctrl: Extend the CLOSID range for policy groups
  resctrl: Allow groups to select multiple named policies
  resctrl: Support named policies on direct-indexed hardware
  resctrl: Enable named policies with -o policy
  resctrl: Report errors when group allocation reads fail
  arm_mpam: Record MSC request PARTID limits and RIS entry counts
  arm_mpam: Build policy scopes for shared PARTID mapping tables
  arm_mpam: Use the smallest internal PARTID count in each scope
  arm_mpam: Set the request PARTID limit for policy groups
  arm_mpam: Add a per-scope allocator for policy entries
  arm_mpam: Bind a request PARTID to a policy entry
  arm_mpam: Write policy settings to internal PARTID entries
  arm_mpam: Unbind a request PARTID from a policy entry
  arm_mpam: Reset and restore policy state on MSC hotplug
  arm_mpam: Map one request PARTID across multiple policy scopes
  arm_mpam: Read and write allocation settings using the mapped PARTID
  arm_mpam: Reuse entries with matching policy settings
  arm_mpam: Map multiple request PARTIDs in one update
  arm_mpam: Wire up named resctrl allocation policies
  Documentation: resctrl: Document named allocation policies
  selftests: resctrl: Add a test for combining named policies
  resctrl: Add KUnit tests for named policies
  arm_mpam: Add KUnit tests for policy entries and PARTID mappings

 Documentation/filesystems/resctrl.rst         |   58 +
 drivers/resctrl/mpam_devices.c                | 1422 +++++++++++++++--
 drivers/resctrl/mpam_internal.h               |   65 +
 drivers/resctrl/mpam_resctrl.c                |  478 +++++-
 drivers/resctrl/test_mpam_devices.c           |  898 +++++++++++
 fs/resctrl/.kunitconfig                       |    7 +
 fs/resctrl/Kconfig                            |   12 +
 fs/resctrl/Makefile                           |    2 +-
 fs/resctrl/ctrlmondata.c                      |   45 +-
 fs/resctrl/internal.h                         |   32 +-
 fs/resctrl/monitor.c                          |   28 +-
 fs/resctrl/policy.c                           |  976 +++++++++++
 fs/resctrl/policy_test.c                      |  865 ++++++++++
 fs/resctrl/rdtgroup.c                         |  172 +-
 include/linux/resctrl.h                       |   42 +
 tools/testing/selftests/resctrl/policy_test.c |  301 ++++
 tools/testing/selftests/resctrl/resctrl.h     |    6 +-
 .../testing/selftests/resctrl/resctrl_tests.c |   16 +-
 tools/testing/selftests/resctrl/resctrlfs.c   |   49 +-
 19 files changed, 5171 insertions(+), 303 deletions(-)
 create mode 100644 fs/resctrl/.kunitconfig
 create mode 100644 fs/resctrl/policy.c
 create mode 100644 fs/resctrl/policy_test.c
 create mode 100644 tools/testing/selftests/resctrl/policy_test.c

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.39.2 (Apple Git-143)

