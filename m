Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476099;
	b=D95uecNzyRJn5o3+k/s1/ulVEXF504IYtGOUPIu2OCcZ9WCHRU42J+jhvp18H606UFRH
	 XMXtngMhS75mW/ZXC39YU6TObpFmZmXGuLda1t/s7YX3uYxz1M+2zEdGIFXVBAZKZokcY
	 zOfVpzw9+wcRpiXqW6wZ2KKOvNdX5ht071be8M5lD8LNTBC3/bhWnRA/IASwKjUNNFHFX
	 aIKgN32YrZuQGtVg+9JTSluOKL5nN54amjnGK9OC8YmVMJhpQMXcDod/dCjuPgnJo4d2V
	 qvkbqx3HudnfcWTvmLiG/12idXm+NHXzv2KdyFJ+7ZhD8gwwxJMFjZx+ISzmvaqmtxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uYFKfqh3A2PWHp5YbxBVUWkJRU5ZiAqwRBsyUM6n4mE=;
	b=b+HI9y/e4TEAEYO8PvBpuJgD4G+/ZIjGO/wKolQ2fgpVlq74WSwAFuY4gq9wHbSttc9N
	 JtjXQcj8DLQqluPzCrbUHUodC7PbNOIaIqA0caH218+pxHfbOGz6aqVR+GMx0Iw9xiPon
	 KwHRl7Mw4deO9f2YtNhWxrho0uJNutr5zJaWM2b/38fT1HfuiErJrvlUW/OGidNwOu+yO
	 wgDbNh+wJ55mCtIeS0FlnyJF0+FisehYN5geCXH/q1lzrlDXzRFiFfVWAGhqmhbYxeKQm
	 ndCO2s4CqPo4F16a6WnWFEkUXMQLFx7MyVZt3+i0DIvwaEqiGmgVgpA707j3O/6oZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TFWtGsmr;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C78606A320
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 02:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C78606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TFWtGsmr
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so65902285a.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 18:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797476098; x=1798080898; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYFKfqh3A2PWHp5YbxBVUWkJRU5ZiAqwRBsyUM6n4mE=;
        b=TFWtGsmrjdpCrbplT/t0EQWrONee4kfRAYFjHuFF00x6oFlqHt98QCo+Jb1MD8aWtk
         T0sYcn3H3iKK35wJNSA4MQiXHOnJ9bVztlaTvpXRJzJV7anvdR5PO6YRlI30DEorW9Z3
         moBSURCLGYBy69gDDkcS3JUE9AzDOzc0011eE7lHObdXiP6+IDSZGomWjmZfrJzs+7Xi
         F2npC101ppqQXXufHCsJ3NSWVnreSyKxMJeiJHSy3ZASYyaiciCrEP2ZWDWKBIeOt/tG
         Uc/Kd7Hi7x04TTtYtJ3ucYksU/mZgV1PBOw+lb4vuHYujsPd1jbgOztkzPDuukeztDlJ
         TaYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476098; x=1798080898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYFKfqh3A2PWHp5YbxBVUWkJRU5ZiAqwRBsyUM6n4mE=;
        b=JJ12tFSMeAgyFuO6SwEAgZkqfz0ylCC4VJrNTTiQ7N16hI6b4FOFq15DuQ8n5jGu0L
         iTzxErQ3MWzPzM1vAOf12OccWNFfxc1ZHgGs1z+3l4bkLPjCgaGTMIN7z4dVPKuPm9Ge
         ask29udGTovXzyc0ZL8aF6CpG3ZOpL6VZX7J2dZuIIO1s4kN/1xKrDvJQYwxWUBTiE27
         1ke36RrpCS5p4C7/Eh2gKMhaRc+2+eYrYxtwMsiDWKd2STwx54eT8mDNTKFanhg+EYlu
         WcXCFaq0aKurvvO+iA4JD1W+AxcvP6hexijEf8Hsd1aT5WBovqxGk+GBbWrjL9aflWo2
         k2zw==
X-Forwarded-Encrypted: i=1; AL+hErE95OXB1o8gSNoMmGB4sPSlNEvBn5x6wDyNdIagadudaDljjcBgg3dWuTks2ChMqdk5w2R8Ym6to089wdU+cO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7URQXkIFsx9Mv8oPo0vMXno1vWHuhQ8kAfYcqzMC0LWBPZ6pw
	fD1Wf2t58DC4+2sWtnUnK1R14apTyZdQznsltwHCgdugJSKYjNhPyy7uVGRI56qbQK4XTLjfomy
	zVIHkKqzShg==
X-Received: from qkbg5.prod.google.com ([2002:a05:620a:a345:b0:94c:950b:3678])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:307:b0:947:b201:faba
 with SMTP id af79cd13be357-94f1355f8d0mr45977885a.66.1797476097574; Wed, 16
 Dec 2026 18:54:57 -0800 (PST)
Date: Wed, 16 Dec 2026 21:54:56 -0500
In-Reply-To: <20261208051402.62287-4-wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208051402.62287-4-wangliang.w@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217025457.748033-1-willemb@google.com>
Subject: Re: [PATCH net 0/2] vxlan: invalidate cached routes on learned MAC migration
From: Willem de Bruijn <willemb@google.com>
To: Wang Liang <wangliang.w@bytedance.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 08 Dec 2026 13:14:03 +0800, Wang Liang wrote:
> A learned MAC can migrate to another VTEP while its per-CPU destination
> cache retains a route to the old VTEP. When the two VTEPs require different
> underlay gateways or interfaces, the FDB shows the new destination but
> subsequent unicast traffic fails to reach it.
>
> Patch 1 resets the remote destination cache in vxlan_snoop(), matching the
> existing reset in vxlan_fdb_replace(). Patch 2 adds a network-namespace
> regression test covering IPv4 and IPv6 outer tunnels and both migration
> directions after warming caches on two CPUs.
>
> The issue was validated on the upstream base below using two-CPU x86_64
> QEMU guests with the same kernel configuration and test initramfs. No
> kernel instrumentation or delay injection was used to trigger the bug.
> The unpatched kernel passes learning, cache warming and FDB migration,
> then fails unicast delivery for both outer families. With the one-line
> fix, all 12 checks pass, including migration back to the original VTEP.
> The reproducer also fails as expected on a BSK 5.15 host kernel.
>
> Validation:
> - GCC 12.2.0 runtime kernel builds with W=1: pass, no compiler warnings.
> - Upstream unpatched regression: both outer families fail at delivery.
> - Upstream patched regression: all 12 checks pass on CPUs 0 and 1.
> - Clang 19.1.7 full allmodconfig with W=1: fails in unchanged Coda code
>   due to unused-but-set-variable warnings promoted by WERROR.
> - Clang 19.1.7 VXLAN directory under allmodconfig with W=1 and WERROR:
>   all four sources compile and the module object links without warnings.
> - Clang 19.1.7 full allyesconfig with W=1: fails in the same unchanged
>   Coda code due to unused-but-set-variable warnings promoted by WERROR.
> - Clang 19.1.7 VXLAN directory under allyesconfig with W=1 and WERROR:
>   all four sources compile and built-in.a is assembled without warnings.
> - Strict checkpatch with human sign-offs: fix clean; selftest has only the generic
>   new-file MAINTAINERS warning. Existing entries cover the new test.
> - Both email patches apply with git am and reproduce the final files.
>
> An initial GCC allmodconfig build encountered a pre-existing
> -Werror=format-truncation diagnostic in kernel/locking/lockdep_proc.c.
> That file is unchanged from the upstream base. Clang 19 allmodconfig
> also encounters pre-existing unused-but-set-variable errors in Coda.
> These files match the upstream base, and no warnings have been suppressed.
> Both Clang full configurations failed in unchanged Coda code. The
> focused VXLAN builds passed for CONFIG_VXLAN=m and CONFIG_VXLAN=y,
> retaining W=1 and CONFIG_WERROR=y. Whole-kernel build validation remains
> limited by these baseline failures; no warnings have been suppressed.
>
> AI assistance and inputs: TRAE provided LLM assistance. The input was a
> supplied proposal to invalidate the per-remote VXLAN destination cache
> on learned-MAC migration, together with the VXLAN/dst_cache
> implementation and existing networking selftests.
>
> Prompt summary for this extended session: review the proposed failure
> mechanism and the introducing commit; implement a minimal upstream fix
> and a CPU-pinned network-namespace regression test; validate unpatched
> and patched kernels on a two-CPU VM; prepare the patch series,
> descriptions, and AI-assistance disclosure.
>
> Affected content: the one-line kernel fix, the shell regression test and
> Makefile registration, both changelogs, this cover letter, and the local
> validation report and test harness. Validation used network namespaces,
> mausezahn, taskset, traffic-control ingress counters, QEMU guests,
> compiler builds, and checkpatch in validation mode. The observed
> outcomes and full-build limitations are listed above.
>
> The human Signed-off-by lines are preserved as the final trailers.
> The human submitter retains full responsibility for reviewing the
> generated content, confirming GPL-2.0-only compatibility, certifying
> the DCO, and defending the submission during review. AI assistance
> is disclosed in prose following generated-content.rst. Upstream commit
> 1e035297ffda ("docs: remove Assisted-by references") removed the
> Assisted-by trailer requirement in October 2026.
>
> wangliang.w (2):
>   vxlan: reset destination cache on MAC migration
>   selftests: net: cover learned VXLAN FDB migration
>
>  drivers/net/vxlan/vxlan_core.c                |   1 +
>  tools/testing/selftests/net/Makefile          |   1 +
>  .../selftests/net/test_vxlan_fdb_migration.sh | 280 ++++++++++++++++++
>  3 files changed, 282 insertions(+)
>  create mode 100755 tools/testing/selftests/net/test_vxlan_fdb_migration.sh
>
>
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29

This series fails the NIPA shellcheck check. Please fix the shellcheck
warnings/errors (you can verify locally with "shellcheck -x -e SC2317 -e
SC2329") and resend as v2.

  patch 2/2: https://netdev-ctrl.bots.linux.dev/logs/build/1235284/15065600/shellcheck/summary

-- 
pw-bot: cr
