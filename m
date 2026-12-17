Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=rZkGzf4I5oyZhi68rCQXdj4It1j/EFutq3CU3RJv5d9S/exIDA3yWZfXCui1pWge5itQ
	 YhYaQ/uyJqMi6Qwd/qyRick05Mo3V8gS0omUQqkIwTT5zHExN3m96cxjDmvEo3eLfzkkQ
	 27fFebMTckLqiG8C20pKCRrME8M2TGQ/znSBLzHjjjcllDtMyjLtT2qFxzYihlwUj79cu
	 XWy5BTrmCXVMD0jGjp80FKC/mAhNJCELBS1lO6JDcv65wF3S/i1vWruL/Mm+ledAPbPus
	 3NG8uN1jKUAu5RbhyMl3N2TLwJRzmTYxYpUvL1GYIwg8sJ3JtLmSmYY3ZcSaVfA3Ahg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=i0pbfeWB4CO/T14Rt8MDYR3icEq72FydQZaeyGppMRg=;
	b=Qv8og7IkC7FVFZACeGcBuX7EXEH21XMRw6hRABKDhFbSPWYy5300agyadjFwcERHVIbB
	 GRHrwK+3/ht9UyysSZZ6q0RGCyvFAZwbz26aaQ+DxSV0NBsi/H2JkHwpeeAqKhYU5H5Z/
	 A/QlEFHlSfzbUoxmswFoNrybI7xuS5STLJzrforaLxUm3vED25ZlSHiq5TO3YAQ9ZOCQv
	 ISZuxU4Huaztyv8/norV6qBFEDdYVF53WalKBWde6EFmAy4QarA4JhCPu3GrUTjYC1/oi
	 3mYyoyMrTCPVqY/jsTd3Uw9ZJibMEk9t58iOizhotUHRwCZQKbdvJZc3j4p9leIADKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0BDFJom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF98606A33F;
	Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0BDFJom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 010011F031CE;
	Thu, 17 Dec 2026 16:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523464;
	bh=i0pbfeWB4CO/T14Rt8MDYR3icEq72FydQZaeyGppMRg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=i0BDFJomwvXfJPBuoLR6Jogno92RNf756u2HTR+d3MALhHLKq3nzJoFBJ+VskA6w7
	 37u5xpMmyXwgYZExcwiDmUyNgNEhikAbR+x7e/zQ//04X+bc5k3L09kGouGlvK24vP
	 MFdpE//rAMWS/OdMScDPYBt+QL4iTmDdHydfmmiFKX+4ewuH7Y9i5K6LXmTFPMxp3h
	 /6YC07q9IsjOj+5nRbtjmLONeGIyCHix2FwRxo2HDlZnH7ZEeCEKaBT/pT8A/rbMho
	 7yrKTOzV3E/PmHlhP1/nzLkdfALkAa0gCnbve6cGXzdJcf5VhXggajOjXbbADNVqwl
	 h37wlBNcZRH2w==
Subject: Re: [PATCH net v2 3/3] selftests: net: add VLAN over macsec MTU test
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Thu, 17 Dec 2026 16:04:23 +0000
Message-ID: <179752346354.3147.17765526596889702774@kernel.org>
In-Reply-To: <20261214100406.2291385-4-xiaolinkui@126.com>
References: <20261214100406.2291385-4-xiaolinkui@126.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says mtu_shrink_below_vlan_hlen "Fails without
  the propagation fix".
- [Low] mtu_shrink_below_vlan_hlen locks in an inconsistent kernel
  behaviour.
- [Low] The VLAN_WORK_MTU comment in net/8021q/vlan.h, "clamp mtu to
  vlan_max_mtu(real_dev)", describes an unconditional clamp.

--

selftests: net: add VLAN over macsec MTU test

This adds a selftest with four cases for the VLAN MTU limit and its
propagation when a VLAN sits on top of a macsec device. A fourth case
checks that a VLAN over a non-macsec lower device is still clamped to
MTU 0. The deferred clamp work is synchronized with busywait instead
of a fixed sleep.

>  - mtu_shrink_below_vlan_hlen: when the macsec MTU drops below
>    VLAN_HLEN there is no meaningful clamp target and the VLAN MTU must
>    be left alone. Fails without the propagation fix.

[Severity: Low]
Is the attribution to the propagation fix correct? This case seems to
follow the saturation fix ("vlan: saturate VLAN_HLEN subtraction in
the MTU limit"), not "vlan: fix MTU propagation over macsec".

Suppose only the saturation patch is applied. The old
vlan_device_event() check still schedules VLAN_WORK_MTU because
1464 > 2. The old vlan_dev_work() then calls netif_set_mtu(vlan10, 2).

dev_validate_mtu() accepts 2 because the VLAN min_mtu is 0. But
vlan_dev_change_mtu() returns -ERANGE because vlan_max_mtu(macsec0)
is 0.

So vlan10 keeps 1464, and ((vlan_mtu == before)) passes even though
the whole propagation patch is missing.

The case only fails when the saturation fix is missing. In that state
the unsigned max_mtu -= VLAN_HLEN wraps to 0xfffffffe, 2 is accepted,
and vlan10 drops to 2. The comment in mtu_shrink_below_vlan_hlen()
already says this:

    # clamp target, so the VLAN MTU must be left alone. Without the fix
    # the limit subtraction underflows and the VLAN MTU is clamped to

The case does catch removing only the zero-skip from vlan_dev_work():

    (max_mtu || !netif_reduces_vlan_mtu(real_dev))

Without it, vlan10 would be clamped to 0.

Could the per-case description say which fix each case actually
validates?

There is a smaller inaccuracy in the same part of the commit message:

  "The other cases busywait on their positive target value."

mtu_shrink_to_zero() busywaits for vlan30 to reach 0, so this is not
quite accurate either.

> diff --git a/tools/testing/selftests/net/vlan_macsec_mtu.sh b/tools/testing/selftests/net/vlan_macsec_mtu.sh
> new file mode 100755
> index 0000000000000..37cd685a69b85
> --- /dev/null
> +++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
> @@ -0,0 +1,199 @@

[ ... ]

> +mtu_shrink_below_vlan_hlen()
> +{
> +	local overhead before vlan_mtu
> +
> +	RET=0
> +	create_stack
> +
> +	# Shrink the lower device until the macsec MTU is below VLAN_HLEN:
> +	# no room is left for the VLAN header and there is no meaningful
> +	# clamp target, so the VLAN MTU must be left alone. Without the fix
> +	# the limit subtraction underflows and the VLAN MTU is clamped to
> +	# the macsec MTU instead.

[Severity: Low]
Should an existing VLAN really be "left alone" here? Once the macsec
MTU is 4 or less, vlan_max_mtu() is 0. vlan_dev_change_mtu() then
rejects any value from 1 to 1463 with -ERANGE, yet vlan10 is expected
to keep about 1464.

Setting 1464 again only works because of the new_mtu == dev->mtu early
return in netif_set_mtu_ext().

Other cases in this test expect a different result for the same
condition:

  - mtu_limit_no_wrap() expects a new vlan20 on a macsec0 with MTU 2
    to get MTU 0.
  - mtu_shrink_to_zero() expects a VLAN over dummy to be clamped to 0.

So 0 is treated as a valid clamp target in those cases.

The behavior also jumps between macsec MTU 5 and 4. In vlan_dev_work():

	if (vlandev->mtu > max_mtu &&
	    (max_mtu || !netif_reduces_vlan_mtu(real_dev)))
		netif_set_mtu(vlandev, max_mtu);

At macsec MTU 5, max_mtu is 1 and the VLAN is clamped to 1. At macsec
MTU 4, max_mtu is 0, the zero-skip fires, and the VLAN stays at about
1464. The "no meaningful clamp target" reasoning applies just as much
to 1.

This case asserts the skip, so making the clamp consistent later
(always clamping to vlan_max_mtu(), including 0) would need a test
change.

Could the commit message explain why existing and newly created VLANs
should behave differently? Or should this case expect 0 instead?

> +	before=$(mtu_get vlan10)
> +	overhead=$((1500 - $(mtu_get macsec0)))
> +	ip -n "$NS" link set dev lower0 mtu $((overhead + 2))
> +	check_err $? "failed to shrink lower0"
> +	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 2
> +	check_err $? "macsec0 mtu $(mtu_get macsec0), expected 2"

[ ... ]

> +	vlan_mtu=$(mtu_get vlan10)
> +	((vlan_mtu == before))
> +	check_err $? "vlan10 mtu $vlan_mtu, expected unchanged $before"

[Severity: Low]
This assertion relies on the zero-skip in vlan_dev_work(). However,
the VLAN_WORK_MTU comment in net/8021q/vlan.h, from "vlan: fix MTU
propagation over macsec", describes an unconditional clamp:

	VLAN_WORK_MTU		= BIT(1), /* clamp mtu to vlan_max_mtu(real_dev) */

Taken literally, that comment means vlan10 should be clamped to 0
here, which is the result this test treats as a failure.

That commit says it updates the comment "to match the new behavior".
The enum's header comment does point to vlan_dev_work() for details.

Should the VLAN_WORK_MTU comment mention that the clamp is skipped for
netif_reduces_vlan_mtu() lower devices when vlan_max_mtu() saturates
to 0?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214100406.2291385-1-xiaolinkui%40126.com
