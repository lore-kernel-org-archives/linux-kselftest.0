Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135625;
	b=lG2Lp2kskFlRHclo0xn4yO99z7HAMayhnVyOcbrGWiUY9K/qpoYj384R/kaQENGbqfoU
	 tvNFBBLFkpdpPnEuhnYMwq1GDYZRMsaXbvcyHVFzIRF0naJWJst/4LT4YCnEv3i10+j13
	 g0mlhIixFfAqhKd4k+QczGgdCzUyIMiHcjq1f8F8rbZ/s4MKVRuJnfwH01DoXkC21NYXP
	 1shmuiGxTEAbmBzWVTKt0HW7Pl6+XHiynmMECeD5ku+lyspWP4oBsNW5dRePY4gFCLLVU
	 xj++xM1s5u0cGkntHDSAnOAMWpGw5Ifq5rAkmkSCTZcO7FOlXGKf+IL9ZnOHZdEMYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/U4KwoKnbNSs9KWSTG87hsvnUdSncNznVgCjk9wqPKg=;
	b=3YbF2e6hslPKSIxVZZzcYZ9IA2FiM7JpS3LwEfhtxBu6IdW1PB7dWA4L6Wm4VDyWHJms
	 sH74oAgtv31TQOne2ddTWoaNTXhp1+4B9NgPLsbFpzRT3c4JrOTMTlzVQAhSnzr4Dt2cB
	 cLNxfJB2lct21Ub3g9aqzHiJGhqLOxcrDxZjZl2lcmj19fYDlUHwYBR7zPlmGgtOB2LFM
	 sfN9/7l9Dff2ChWrUizPQlCXfFYQJVI08ZsJTI4TQAh3QfSVR4EWqyAv9XVQ9j0Hvug/N
	 7YLbrtgzjDOCo8vKjDAUkxSa2R1k9IOKPo81jHsEPOLoc332ppsUU+EzEaAql/m6iwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFEHg+dX;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3E3606A329
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 04:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D3E3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFEHg+dX
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923f6e829e3so15008356d6.3
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797135624; x=1797740424; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/U4KwoKnbNSs9KWSTG87hsvnUdSncNznVgCjk9wqPKg=;
        b=eFEHg+dX3A0hxRefUoIP664tPvB/LncscNR/G6x+eaKnx3qhE6cQt43JotGXBPAaXg
         EB1A0xjWiHIvKoG9W/v3vQ23gr4KnAN76V466rPQnXp274Cc/hlMjlmAGRxcH3SUFrSS
         JnlrvpnABgY74sReTZm/xY4A/TpfAn7MAUDGIRxAeGwnGuVQLiDARrm3Bzy5WjfGvMXh
         S2dkUgx90fQP4g+Etg6zQ7W7uvowQjSkvVFGihvlQ/Rmcwzzm4gChUrZXBeP2mknuIbS
         SxI8jR/b1Vy15E0ri087UKTDY1TniDhhhfMZlambKl3AVqITmqRGfOHcBq3xBaRBg8dh
         na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135624; x=1797740424;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/U4KwoKnbNSs9KWSTG87hsvnUdSncNznVgCjk9wqPKg=;
        b=s73/REPdKHsgCBu8HcGWR/RgN77S5apxakHI4NcrU9u3stdOj/KWDbGrh5QKBYD+ev
         bBxUrUoAmOrfZDnIOdiLdEQp8Md/wVGivzHM30HDLtd9sGzxSOo1o8envQ5wmunEJFmd
         Rq2t8Aqjb5EgDj4UGzTlF5NbmivD/rTPup/J0rlIv6mgDsSD7KoTh0Amhkx6LjyjEIK4
         elcvz8sqrGgqRtARiRstz74CVz5BXA+PGB3CAISoaY85P1kx0iZGoUDFxcAgjHrsikdO
         c1P4EL+6zJTGo38SnCOA3/6vfw0oN+jPY56w3yQVwJ8U/JxIaYGxQJSDZzKt+w9pyie1
         IQpw==
X-Forwarded-Encrypted: i=1; AL+hErHVbnX98fZ09BcFjHfdeDr1b29juNfA/eLU7jnpXD5OpI/7h99Ne/LVfkBTHrABK3EWD6WwJfebEqZXWRfw/Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8gkjyHThOGd2X/t1Lhn6PAuo0a5/Bqmu9ZrqKR8hWCHwWc8oh
	y1SPQpREN5iIXAv4kbgqvZ+Fpj7nDOmyYBEindQC+a0qm1V9+Cp//T8I2gzInI6fh4NCNgbmh3q
	1QbSs2oqHlg==
X-Received: from qvpl4.prod.google.com ([2002:ad4:4084:0:b0:924:965:1595])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4412:b0:923:c6d8:def4
 with SMTP id 6a1803df08f44-923f5e961e4mr62255106d6.50.1797135624018; Sat, 12
 Dec 2026 20:20:24 -0800 (PST)
Date: Sat, 12 Dec 2026 23:20:23 -0500
In-Reply-To: <20261204190143.633361-1-hemendranaik@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204190143.633361-1-hemendranaik@gmail.com>
Message-ID: <willemb.180e74ccff523@google.com>
Subject: Re: [PATCH net-next v11 0/4] net/sched: sch_fq_pie: add per-flow
 class statistics
From: Willem de Bruijn <willemb@google.com>
To: "Hemendra M. Naik" <hemendranaik@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us, jhs@mojatatu.com, 
	shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net, toke@redhat.com, 
	liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, vishy0777@gmail.com, tahiliani@nitk.edu.in, 
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Content-Type: text/plain; charset="utf-8"

Hemendra M. Naik wrote:
> FQ-PIE runs an independent PIE controller per flow but exposes no
> per-flow statistics. This series wires up fq_pie_class_ops to expose
> per-flow AQM state (prob, delay, deficit, avg_dq_rate) via
> 'tc -s class show', following a similar pattern as FQ-CoDel.
> 
> This patch series is accompanied by a companion iproute2 patch series that
> will be posted on net-next as well.
> 
> Both the kernel and iproute2 patches can also be found in GitHub:
> - https://github.com/H-N41K/linux-net-next/tree/fq_pie_class_stats/
> - https://github.com/H-N41K/iproute2-next/tree/fq_pie_class_stats
> 
> ---
> Changelog:
> 
> v11:
> - Addressed Sashiko review comments:
>   - Made use of WRITE_ONCE() macro on per-flow variables: deficit, qlen, backlog, vars.accu_prob
>   - Updated tc-pie-xstats doc strings in tc.yaml
>   - Updated the commit messages in patches 1/4 and 4/4
> 
> v10: https://lore.kernel.org/netdev/20261109071017.438478-1-hemendranaik@gmail.com/
> - Update Documentation/netlink/specs/tc.yaml for fq_pie
> 
> v9: https://lore.kernel.org/netdev/20260928043358.6866-1-hemendranaik@gmail.com/
> - Add a blank line between structs in commit 1/3.
> 
> v8: https://lore.kernel.org/netdev/20260922205924.32173-1-hemendranaik@gmail.com/
> - No code changes since v7.
> - Reword commit message to reflect usage of div_u64().
> 
> v7: https://lore.kernel.org/netdev/20260919060125.38063-1-hemendranaik@gmail.com/
> - No code changes since v6.
> - Rebased over the latest net-next tree and re-submitted patch.
> 
> v6: https://lore.kernel.org/netdev/20260917204225.275251-1-hemendranaik@gmail.com/
> - Address Sashiko review comments:
>   - Revert the fq_pie flows range to [1..65536]. 
>   - Also drop the accompanying selftest 83be change.
>   - Compute the per-flow delay with div_u64() on the full 64-bit
>     nanosecond value.
>   - Widen avg_dq_rate to u64 before scaling it by PSCHED_TICKS_PER_SEC.
>   - Document the 36 to 64 byte xstats growth in the patch 1 commit message.
>   - Fix selftest 83c0. The ping payload exceeded the TBF burst so no
>     packet ever reached fq_pie, and the missing -W left the run waiting
>     out ping's default timeout.
> 
> v5: https://lore.kernel.org/netdev/20260902035231.81866-1-hemendranaik@gmail.com/
> - Addressed Sashiko review comments:
>  - Omitted .tcf_block / .bind_tcf / .unbind_tcf from cl_ops (statistics
>    only being exported; filter attach to fq_pie is now disabled).
>  - Dropped empty tc_fq_pie_xqd_stats placeholder; class_stats is a direct
>    struct member.
>  - Limited flows to [1..65535] so per-flow class handles fit in a 16-bit
>    TC minor.
>  - Rewrote selftest 83c0 with TBF + fq_pie, ping traffic, and
>    matchCount 1 on per-flow stats output.
>  - Updated selftest 83be for the new flows limit.
>  - Dropped the tools/include UAPI mirror changes from patch 3/3.
> 
> v4: https://lore.kernel.org/netdev/20260727164056.106203-1-hemendranaik@gmail.com/
> - Fixed unaligned commit message; moved typo fixes to another patch.
> 
> v3: https://lore.kernel.org/netdev/20260630183702.170798-1-hemendranaik@gmail.com/
> - No changes since v2.
> - Resent after the previous submission was deferred due to the
>   net-next tree closing during review.
> - Updated corresponding iproute2 patch in response to review comments;
>   kernel patches unchanged.
> 
> v2: https://lore.kernel.org/netdev/20260614125000.6058-1-hemendranaik@gmail.com/
> - Addressed ABI backward compatibility issue for tc_fq_pie_xstats.
> 
> v1: https://lore.kernel.org/netdev/20260531125314.22492-1-hemendranaik@gmail.com/
> - Initial submission
> 
> Hemendra M. Naik (4):
>   net/sched: sch_fq_pie: add per-flow statistics via class ops
>   selftests: tc-testing: add fq_pie per-flow class stats test
>   net/sched: pie: correct tc_pie_xstats field documentation
>   Documentation/netlink/specs: tc: describe fq_pie per-flow class stats
> 
>  Documentation/netlink/specs/tc.yaml           | 32 +++++++
>  include/uapi/linux/pkt_sched.h                | 21 ++++-
>  net/sched/sch_fq_pie.c                        | 88 ++++++++++++++++++-
>  .../tc-testing/tc-tests/qdiscs/fq_pie.json    | 27 ++++++
>  4 files changed, 165 insertions(+), 3 deletions(-)
> 
> -- 
> 2.34.1
> 

Please respond to or address the sashiko Medium findings

pw-bot: cr

