Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739138;
	b=NPaRVF6gUDbY95HdnlotvvIhAx6cNP3rjtPP+aLmdJTEudQAjIkFnuJMY+0mMrteglgU
	 UzKG9PPctjHj++iwORrt95LTNJtXuyorfVGKJ8dAZ2aJZY4JSI/SqCsitXMLdELOKv2dy
	 0C5gRiMC9V+WZEXc3AlA/0QjPckH6mIpJPiQS3KOupU8ly0onPOq+KO7KdkJAttuJA8JJ
	 ej/BlQvqbPcnqBOf3WPlLJD2K0G1NVy7aEI9T+RRkiT2h6IYlwg+ngc4jgQjB1hoft9FB
	 Y7LoQb68WXF8RIK8ZAqHrQ1s/zbbdL7bmJ/OGLUaoMzFNpPyi+W3XopnDwOxttEExMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739138;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u+jMgNF2SGdS7W9UqZzFeBW7iN9Z4R4bEgjO5lnBb7A=;
	b=XfrHCyV5oceDfY4xV4B8fwbBCGtTy/OCGtoFLYTmDlv7vCV0jk6xGzZHoroSg6Z7fflt
	 AYBQOWPcqBXoiWN5m5pMqdpyT3vkBSC6yQwA0vADqiCOdh1cwNj9ufbN6/HcCo7GA/Au3
	 cW3e1zvLvQLaY504Q7RtgRVSF8LKy/BQZfqyoUeSfDgUoLSYi2bJY//vaMoVr5HMGk9iG
	 3/tLyqex+7U78ZKLfe8hJdU/HRTu4T2dEoOdD59WbI7796LuXladSWXkczrOLRTg/610y
	 IDRwNJ4ijcXzFvFp8fIF7G5DIMM06HCcMskjSh3HmiEiLhIC0vr8Z0Gck8TPIWip1zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VBzUegDJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D30E8606A31F;
	Thu, 31 Dec 2026 17:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VBzUegDJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F369B497;
	Thu, 31 Dec 2026 09:45:32 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.83.112])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 98C663F85F;
	Thu, 31 Dec 2026 09:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798739135; bh=7kNlK3HlE3ppJmAJWJjXDxqWXu7siyxqBJCQLj7UmYI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VBzUegDJEzmTpiLKWwuzeRLU8hd/jXRHg0Z1wO/Su103j9vWrMcp8ueuAN8SVw649
	 koNTSEx51gKdtsqyez5h64F/nOJPfVyHDmMzgSOlsAuQexus/fwvGNmXYmHu0Bgodh
	 ILzCjpV6sdL8IAAeWQgX0wSEbwe9QUHQ4wacCTdY=
Message-ID: <8f328f4d-7a11-4150-b5b7-56ac64735c87@arm.com>
Date: Thu, 31 Dec 2026 17:45:28 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [RFC PATCH v2 00/25] resctrl: Introduce named allocation policies
To: Yunhui Cui <cuiyunhui@bytedance.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, james.morse@arm.com
Cc: Dave.Martin@arm.com, babu.moger@amd.com, fustini@kernel.org,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, corbet@lwn.net,
 rdunlap@infradead.org, brendan.higgins@linux.dev, david@davidgow.net,
 raemoar63@gmail.com, x86@kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com,
 linux-doc@vger.kernel.org
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Yunhui,

On 23/12/2026 03:38, Yunhui Cui wrote:
> This series lets resctrl control groups select named allocation policies.
> Multiple groups can use the same resource settings while retaining
> independent task and CPU assignments and monitoring.
> 
> Motivation
> ----------
> 
> Resctrl normally uses the same ID to identify a control group and index
> its hardware allocation settings. Consider an MPAM controller that
> accepts 256 request PARTIDs and has 32 internal entries. Giving each
> group its own entry limits the number of groups to 32, even when several
> groups need identical settings. PARTID narrowing lets those groups
> retain distinct request IDs and share an internal entry.
> 
> From RFC v1 to v2
> -----------------
> 
> RFC v1 separated group IDs from hardware entries. A group could use a
> private entry on a controller it configured and the default entry on
> another controller. Each explicit allocation still used a private
> entry on the affected controller. [1]
> 
> Ben Horgan pointed out that allocating an entry on a write to the
> existing schemata file could make that write fail when entries ran out.
> He proposed exposing the settings separately and letting users choose
> which groups share them. V2 introduces an opt-in interface for that
> choice. [2]

Thanks for considering my comments.

> 
> [1] https://lore.kernel.org/all/20261130022929.71748-1-cuiyunhui@bytedance.com/
> [2] https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/
> 
> Named allocation policies
> -------------------------
> 
> The -o policy mount option exposes named policies under policies/ and
> groups that select them under policy_groups/. A policy uses the
> existing schemata format. A group can select several policies, with each
> resource and domain pair specified by at most one selected policy.
> 
>     /sys/fs/resctrl (-o policy)
>     |
>     +-- policies/
>     |   +-- cache/schemata           L3:1=f;2=f
>     |   `-- bandwidth/schemata       MB:0=60

How many L3 resctrl domains and MB resctrl domains are in your example system? The resctrl domains for L3 and MB are
both identified by the L3 cache ids and so have the same number of domains. If the MB resource is backed by the same
MPAM class as the L3 resource then they necessarily have the same intPARTID mapping and so it doesn't seem right for
them to have different policies. MB may be backed by a separate MPAM class from L3 only if there is a single L3
instance.  Once NODE scope is introduced [1] then MB_NODE and L3 resources will be able to have different numbers of
domains.

For MPAM the scope and domain together, rather than the resource and domain, determine which mapping is used. Once we
can distinguish MB_L3 and MB_NODE then we can consider having different policies for them.

I think the policy files could do with some more structure rather than just allowing any domain and resource. Otherwise
it could be quite difficult for the user to know what can go in the file and if a new file with a given set of resources
and domains can be created.

Perhaps info/policies/<scope>/<domain>/<policy_name>/schemata? This is in info/ so it can't be confused with a control
group.

On creation of <policy_name> the schemata file would have all the controls with that scope populated with defaults. It
would be simpler to not have domain in this hierarchy but there has been talk of supporting systems where the properties
of the controls differ between caches and so different domains would need different policies. If we consider a setup
where multiple controls per resource are supported [2] then this could look something like:

Here there are two L3 instances and a single memory node. Both have MAX bandwidth controls. The default policy for each
scope domain is shown in a schemata file at info/policies/<scope>/<domain>.

info/policies/L3/0/schemata: L3_MIN:0
                             L3_MAX:128
                             L3:FFFF
			     MB_L3_MAX:256

info/policies/L3/0/other/schemata: L3_MIN:50
                                   L3_MAX:75
                                   L3:FF0F
	                           MB_L3_MAX:132
info/policies/L3/0/...

info/policies/L3/1/schemata: L3_MIN:0
                             L3_MAX:128
                             L3:FFFF
                             MB_L3_MAX:256
info/policies/L3/1/other/schemata: L3_MIN:60
                                   L3_MAX:66
                                   L3:F0FF
                                   MB_L3_MAX:256
info/policies/L3/1/...

info/policies/NODE/0/schemata: MB_NODE_MIN:0
                               MB_NODE_MAX:256

info/policies/NODE/0/other/schemata: MB_NODE_MIN:40
                                     MB_NODE_MAX:200
info/policies/NODE/0/...


>     |
>     +-- policy_groups/
>     |   +-- g1/policy                cache bandwidth
>     |   `-- g2/policy                cache
>     |
>     `-- ordinary/schemata            per-group settings
> 
> Editing cache updates both groups. Editing bandwidth updates only g1.
> Omitted settings use the defaults. A group can clear its selection by
> writing "default" to its policy file.
> 
> Ordinary groups continue to configure their own allocations through
> schemata. Selecting policies or editing a policy in use can return
> ENOSPC if the operation requires a free hardware entry.

I still think this kind of -ENOSPC behaviour for "ordinary" groups is undesirable. Even if it is hidden behind a mount
option. Also, the distinction between ordinary groups and policy groups seems overly complicated to me. I'd hope that we
can keep to just one kind of control group. Can we make the only difference between new control groups that support
indirect configuration and the current control groups just be different schemata in the schemata files. Users will need
to learn about new schemata anyway with the introduction of multiple controls per resource [2]. These new schemata could
be named something like POLICY_<scope> for a system with PARTID narrowing supported and enabled at the L3 and MB but not
at L2 the schemata in the control groups could look like:
schemata: L2_MAX:0=128;1=85 # works as normal
          L2_MIN:0=0;1=0
          L2:0=FF;1=FF
          POLICY_L3:0=;1=other # domain 0 uses the default policy and domain 1 a user chosen policy
	  POLICY_NODE:0=other # a user chosen policy for the only domain

My thoughts are all from an MPAM point of view and I don't know how this would adapt to RISC-V.

[1] https://lore.kernel.org/linux-arm-kernel/20260831172245.42253-1-fenghuay@nvidia.com/
[2] https://lore.kernel.org/lkml/b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com/

Thanks,

Ben

> 
> Architecture support
> --------------------
> 
> On hardware with direct indexing, each group gets its effective
> settings at its own CLOSID.
> 
> On Arm MPAM, an MSC shares its request-to-internal PARTID mapping table
> across its narrowing RISs. A resource component can span multiple
> MSCs, which must use the same internal index for that component. The
> driver groups the linked components and MSCs into a policy scope.
> Each scope selects its internal index independently.
> 
> The diagram follows g1's request PARTID across the two L3 domains in
> the example. MSC A and MSC B use entry 7 in scope A. MSC C uses entry 5
> in scope B.
> 
>                        g1 (request PARTID 32)
>                                     |
>                    +----------------+----------------+
>                    v                                 v
>     + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +
>     : Scope A (L3 domain 1)       :   : Scope B (L3 domain 2)       :
>     : MSC A   32 -> 7             :   : MSC C   32 -> 5             :
>     :   +-- RIS 0                 :   :   `-- RIS 0                 :
>     :   `-- RIS 1                 :   :                             :
>     : MSC B   32 -> 7             :   :                             :
>     :   `-- RIS 0                 :   :                             :
>     + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +
> 
> Where g1 and g2 have identical effective settings within a scope,
> their request PARTIDs can select the same entry. Editing their shared
> cache policy can update both groups' mappings. The driver prepares
> the entries and saves the affected mappings before changing them.
> It verifies the writes before publishing the new bindings and attempts
> to restore the previous mappings if a write fails.
> 
> RISC-V CBQRI controllers with RCID mapping could use the same resctrl
> interface in a follow-up.
> 
> Reviews and feedback are welcome.
> 
> Yunhui Cui (25):
>   resctrl: Prepare CLOSID selection for policy groups
>   resctrl: Introduce named allocation policies
>   resctrl: Extend the CLOSID range for policy groups
>   resctrl: Allow groups to select multiple named policies
>   resctrl: Support named policies on direct-indexed hardware
>   resctrl: Enable named policies with -o policy
>   resctrl: Report errors when group allocation reads fail
>   arm_mpam: Record MSC request PARTID limits and RIS entry counts
>   arm_mpam: Build policy scopes for shared PARTID mapping tables
>   arm_mpam: Use the smallest internal PARTID count in each scope
>   arm_mpam: Set the request PARTID limit for policy groups
>   arm_mpam: Add a per-scope allocator for policy entries
>   arm_mpam: Bind a request PARTID to a policy entry
>   arm_mpam: Write policy settings to internal PARTID entries
>   arm_mpam: Unbind a request PARTID from a policy entry
>   arm_mpam: Reset and restore policy state on MSC hotplug
>   arm_mpam: Map one request PARTID across multiple policy scopes
>   arm_mpam: Read and write allocation settings using the mapped PARTID
>   arm_mpam: Reuse entries with matching policy settings
>   arm_mpam: Map multiple request PARTIDs in one update
>   arm_mpam: Wire up named resctrl allocation policies
>   Documentation: resctrl: Document named allocation policies
>   selftests: resctrl: Add a test for combining named policies
>   resctrl: Add KUnit tests for named policies
>   arm_mpam: Add KUnit tests for policy entries and PARTID mappings
> 
>  Documentation/filesystems/resctrl.rst         |   58 +
>  drivers/resctrl/mpam_devices.c                | 1422 +++++++++++++++--
>  drivers/resctrl/mpam_internal.h               |   65 +
>  drivers/resctrl/mpam_resctrl.c                |  478 +++++-
>  drivers/resctrl/test_mpam_devices.c           |  898 +++++++++++
>  fs/resctrl/.kunitconfig                       |    7 +
>  fs/resctrl/Kconfig                            |   12 +
>  fs/resctrl/Makefile                           |    2 +-
>  fs/resctrl/ctrlmondata.c                      |   45 +-
>  fs/resctrl/internal.h                         |   32 +-
>  fs/resctrl/monitor.c                          |   28 +-
>  fs/resctrl/policy.c                           |  976 +++++++++++
>  fs/resctrl/policy_test.c                      |  865 ++++++++++
>  fs/resctrl/rdtgroup.c                         |  172 +-
>  include/linux/resctrl.h                       |   42 +
>  tools/testing/selftests/resctrl/policy_test.c |  301 ++++
>  tools/testing/selftests/resctrl/resctrl.h     |    6 +-
>  .../testing/selftests/resctrl/resctrl_tests.c |   16 +-
>  tools/testing/selftests/resctrl/resctrlfs.c   |   49 +-
>  19 files changed, 5171 insertions(+), 303 deletions(-)
>  create mode 100644 fs/resctrl/.kunitconfig
>  create mode 100644 fs/resctrl/policy.c
>  create mode 100644 fs/resctrl/policy_test.c
>  create mode 100644 tools/testing/selftests/resctrl/policy_test.c
> 
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045

