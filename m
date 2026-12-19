Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654655;
	b=EDipL6UDj/KjMPgZl8/hCWhsVY6OQRZBhJYlrglyhlSmDk4hszcflOMgZJM4e4svpA6u
	 rImgHBzqeMyVMgtluiEp+kXNQjvOpUYvugAGnhqGLWeciPq1pcMbPFnPNrx4Vcz0j3QQ/
	 aB3hCnVAyRDR1lNsLYxY9XVRAmIVarD7HS41PymfVkMmNgifqBOimSkZ74cmLKP6VPd1V
	 Rs6P677c03QaVsMpMaNKqcIh0V0JtuPfacjuImsmhd3OsaGKeXfCxt4nG7gdb5j3KrwOA
	 t0zX2nrvLFjvg2ZKvv4QRsWnb2nR2KYdTdRpWLi1WLYqQtJdHEVGZao5pDSuhCoy2Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654655;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gDBOtchPAILREikqVD5ZKqDKqmh+HtQcNGkymKuFqRU=;
	b=U/NY4krEIHR8EVJQ2a+t5/4H6KCi7nUWjfWi/goMKdylgiQz4SmxP5OP47sKnDapfhha
	 oGrKp5yiCqyxo5PYqovLBQI6nErmduId+WjL26d4n0sMhYHK09sG4/O7zNMemq9SzR4e2
	 SuPHp7P3fnaduIllLW891DVbY5LfYzYZgnPZ3fHE3K1x4wucCC2yhUZloHCPW4nrrQX3w
	 44msWRxrkxwrUlANdV7Tpe/ulTyyHbtYze5A+C7BOyc0j5mj2nnIgkSLRrTEPatssyvdr
	 fh/ItGB8MFh2elpriLE9o75ZHTdarZBDMKyR7vePVXQ7QDZZrDvk5TiRPq4SQ+VPIQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="or/TM+Sr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597D5606A688;
	Sat, 19 Dec 2026 04:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=or/TM+Sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6BC1F000E7;
	Sat, 19 Dec 2026 04:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654654;
	bh=gDBOtchPAILREikqVD5ZKqDKqmh+HtQcNGkymKuFqRU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=or/TM+SrjzM8vBbo8H2vRjnkHE7SxE7A3GNJrKxxd9oEX+wzkVN62GEJrwRYLCsDl
	 fYN5M2AUAL9Do9ydz3fgw8llPCMoZGkhr156OYYj7NSeFHRl+haejgdSmTSNccl1do
	 HxE6cNOSNqdltUnNQeJ+ee+lr5N2huSBi06zPQyKzaVuHJdzYOTWU2D+Lma7UvBR35
	 Brhf3tqGYw1h7VulBNzCPcOsLJXEdKrjJgtAzoOyQ8CHd0QVU7fkG52uXs+xNTxo33
	 V7MHAF5ZQL5jQ3v8nz1HJcqAi2u4QrCQ97Ieh5p7KjvaprbVe5hZyZvJ6vc/b4KoAu
	 GfMf/FZqSCtTQ==
Subject: Re: [PATCH net-next v7 12/12] selftests: net: add amt_gw_v6.sh for
 the IPv6 netlink attributes
From: netdev-bot+sashiko@kernel.org
To: omar@blockcast.net
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 horms@kernel.org, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com
Date: Sat, 19 Dec 2026 04:30:53 +0000
Message-ID: <179765465375.3147.14845787350463785452@kernel.org>
In-Reply-To: <20261214233455.666983-13-omar@blockcast.net>
References: <20261214233455.666983-13-omar@blockcast.net>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In tools/testing/selftests/net/amt_gw_v6.sh,
  probe_v6_gateway() decides to skip the whole file based only on the…

--

selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes

This adds a selftest with no data plane. It checks link creation and
readback for the AMT IPv6 local and discovery attributes, and checks
that invalid combinations are rejected with the expected extack message.
A probe at the start skips the whole file when iproute2 or the kernel
lacks IPv6 AMT support.

> diff --git a/tools/testing/selftests/net/amt_gw_v6.sh b/tools/testing/selftests/net/amt_gw_v6.sh
> new file mode 100755
> index 0000000000000..e692855850860
> --- /dev/null
> +++ b/tools/testing/selftests/net/amt_gw_v6.sh

[ ... ]

> +# Probe on the readback, not only the exit code: an iproute2 without the IPv6
> +# attributes may pack the literal into the 4-byte attribute, which this kernel
> +# refuses and an older one truncates. Skip only for missing IPv6 AMT support.
> +probe_v6_gateway()
> +{
> +	local got
> +
> +	if ! ip link help 2>&1 | grep -q amt; then
> +		echo "SKIP: missing amt support in iproute2"
> +		exit "$KSFT_SKIP"
> +	fi
> +
> +	if ! add_amt amtprobe mode gateway local "$V6_LOCAL" \
> +	     discovery "$V6_DISC"; then
> +		case "$ADD_ERR" in
> +		*"binary attribute size out of range"*)
> +			# An older iproute2: the exact attribute length refused
> +			# the 16 bytes.
> +			RET=0
> +			log_test "16-byte IPv4 address attribute is refused"
> +			echo "SKIP: iproute2 lacks IPv6 AMT support"
> +			exit "$KSFT_SKIP"

[Severity: Medium]
Can this case arm hide a regression in the IPv6 attributes it is meant to
test?

The extack text it matches is the generic one from lib/nlattr.c:

lib/nlattr.c:nla_validate_range_unsigned() {
    ...
		if (binary)
			NL_SET_ERR_MSG_ATTR_POL(extack, nla, pt,
						"binary attribute size out of range");
    ...
}

All four address attributes in amt_policy in drivers/net/amt.c use the
same policy:

	[IFLA_AMT_LOCAL_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
	[IFLA_AMT_LOCAL_IP6]	= NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),
	[IFLA_AMT_DISCOVERY_IP6] =
		NLA_POLICY_EXACT_LEN(sizeof(struct in6_addr)),

iproute2 prints only the message text, not which attribute it refers
to. So this arm cannot tell an older iproute2 putting 16 bytes into
IFLA_AMT_LOCAL_IP or IFLA_AMT_DISCOVERY_IP apart from a length mismatch
on IFLA_AMT_LOCAL_IP6 or IFLA_AMT_DISCOVERY_IP6.

Two ways the second case could happen: a later kernel change breaks the
IFLA_AMT_*_IP6 policy length, or an iproute2 that supports IPv6 sends a
wrongly sized IFLA_AMT_*_IP6.

In both cases the probe would log "16-byte IPv4 address attribute is
refused" as [ OK ], though nothing confirmed it was the IPv4 attribute.
It would then exit with KSFT_SKIP and skip every later check, so the
run reports OK plus SKIP where it should report FAIL.

The comment above the function says "Skip only for missing IPv6 AMT
support". Could the probe confirm that iproute2 really lacks IPv6 AMT
support before it skips here? Alternatively, could it treat this
message as a FAIL without the passing log_test line?

> +			;;
> +		*"Local attribute is required"*|*"expected rather than"*|\
> +		*"IPv6 support is disabled"*|*"Unknown device type"*)
> +			echo "SKIP: no IPv6 AMT support: $ADD_ERR"
> +			exit "$KSFT_SKIP"
> +			;;
> +		esac
> +		echo "FAIL: cannot create an IPv6 gateway: $ADD_ERR"
> +		exit "$KSFT_FAIL"
> +	fi

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233455.666983-1-omar%40blockcast.net
