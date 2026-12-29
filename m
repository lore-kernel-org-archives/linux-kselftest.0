Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540069;
	b=2t5lFccCTKIdJMoRukVxxip6UB4CYvgGqVL/6W8ioJCIzXhS0gQ8p0bTy7nlft+5Fhpo
	 67+Mqwe0zS4FpdhasZrEVjnVBHBcxC72+6vWuAW+QL4ACm+1UHbV73W4apELeYeA9kk1A
	 Nbm3Q06/gwi0Vv6DY8y35/nuInaKdv6oi2EsI7ZXcYQrJ9VHyn4fnohh72pTyZYsQbQVC
	 uCmhGVLXtUGInP8/M9a8ad6KTEGa9KLhmyjF5cuikVCMCiok3VnrgtGWeXwGgbR3oK9t7
	 2PmT6m/IoVyppxMIcGrXWxYa+SCthD8zKBpZew7pFeIlnT2nAa+5GbBdkN5Ap53hiIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540069;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GNsHxC9tLmmKGThUojw1QSNm4080rjHPR1qCQM1BOTs=;
	b=PovCfgmi4mi23+LMurE50XUEVVDgSjH+WjAYiIcxBPwrEfix3ZuRffDn87o8dFqyTnjs
	 noTV3/k6QLbUM4isO0OhZkgu9YpIpCzjW6nVsiDG6w7ufysbjI5ny6yoLI47AZv1sGEyw
	 F967Rr2YWPR6Qo6kmU4ULKNiEotldBALZhcsbrnbFQJmHg32fLi+g3NQXQFnByv+sncPT
	 3k2zU/DTya/+KFWjAR6UZqjqD5oZYG2Qsc+XDY0JU1B111sNUKr5WIxOiTYEm6vK1vEFH
	 ocQeoTOcTpwMMLQj2CqScJ47WxJxGiU7x2l0+BKR2bn7V9l44Tw+otZ4IfBYPxrDoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCJ6iLGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B6D606A68A;
	Tue, 29 Dec 2026 10:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCJ6iLGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECAAF1F000DC;
	Tue, 29 Dec 2026 10:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540068;
	bh=GNsHxC9tLmmKGThUojw1QSNm4080rjHPR1qCQM1BOTs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nCJ6iLGRIEEsg4vrUwlags469k4vLG1+Y/hSWtJowpKMOglBP4KuI6D/GlMeb11xe
	 GjRzB7IynU5fRYcH3pp/YJQVE0ypTxKdVhkJQMwKlBvgKeLj8anftomCIV58vc0U+B
	 /3XS6LxYkhmKwZnrDF8gb5COlsXsnbtVKrPq4YS3Q/9xM4BQOZsz6tqRYl5q5m6qhl
	 MXiGzdlPRqj5CXK8Gos9483uRXC7iOEgZV6/oeAkja5wSXr5CPItQCrEiaOlFJC083
	 3YHoS6sQhWs7I9gvCeaV4hDjCL1dNEHvDQAvekv4qPc+WLTLpbYeOoTucOrgV5+2U8
	 sxRYi/2bNb1NQ==
Subject: Re: [PATCH net v3 3/3] selftests: net: add VLAN over macsec MTU test
From: netdev-bot+sashiko@kernel.org
To: xiaolinkui@126.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, shuah@kernel.org, sd@queasysnail.net,
 netdev@vger.kernel.org, horms@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, xiaolinkui@kylinos.cn
Date: Tue, 29 Dec 2026 10:27:47 +0000
Message-ID: <179854006754.2435140.11264301793693879198@kernel.org>
In-Reply-To: <20261225095644.186852-4-xiaolinkui@126.com>
References: <20261225095644.186852-4-xiaolinkui@126.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] vlan_macsec_mtu.sh can exit 0 (PASS) without completing any
  test case when macsec0 is missing or its MTU cannot be read.
- [Low] The propagation tests do not exercise one of the two changes made
  by commit "vlan: fix MTU propagation over macsec".
- [Low] mtu_limit_no_wrap() accepts a failed MTU lookup as a valid MTU of
  0.
- [Low] The prerequisite probe in setup_prepare() can turn a regression
  in the feature under test into a SKIP.
- [Low] The manual-change check in mtu_limit_no_wrap() does not establish
  what its comment and log message claim, namely that the VLAN limit…
- [Low] selftests/net: unchecked setup_ns() return misreports skip in
  setup_prepare()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but MTU
  propagation from the lower device to macsec underflows when the lower…
- [Medium] This problem wasn't introduced by this patch, but the legacy
  ioctl VLAN creation path still ignores the macsec VLAN MTU limit.

--

selftests: net: add VLAN over macsec MTU test

This commit adds vlan_macsec_mtu.sh, a selftest for the VLAN MTU limit and
its propagation over macsec. It has three cases that stack a VLAN on macsec
and one that covers a non-macsec lower device reaching MTU 0. The script is
also added to TEST_PROGS in the net selftests Makefile.

> diff --git a/tools/testing/selftests/net/vlan_macsec_mtu.sh b/tools/testing/selftests/net/vlan_macsec_mtu.sh
> new file mode 100755
> index 0000000000000..42f83b9a84f6a
> --- /dev/null
> +++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
> @@ -0,0 +1,176 @@

[ ... ]

> +setup_prepare()
> +{
> +	setup_ns NS
> +	defer cleanup_all_ns
> +
> +	if ! ip -n "$NS" link add name probe0 type dummy 2>/dev/null ||
> +	   ! ip -n "$NS" link add link probe0 name probe1 type macsec \
> +		encrypt off 2>/dev/null ||
> +	   ! ip -n "$NS" link add link probe1 name probe2 type vlan id 1 \
> +		2>/dev/null; then
> +		log_test_skip "dummy, macsec or 8021q support is missing"
> +		exit "$EXIT_STATUS"
> +	fi

[Severity: Low]
Should setup_prepare() check the return value of setup_ns() here? When
ip netns add fails, for example without CAP_SYS_ADMIN or with
CONFIG_NET_NS disabled, setup_ns() in lib.sh does not exit. It prints
"Failed to create namespace" and returns $ksft_skip to the caller.

That status is ignored, so the script goes on to the probe with $NS set
to the name of a namespace that does not exist. The first ip -n "$NS"
link add then fails with its stderr discarded, and the test reports:

	dummy, macsec or 8021q support is missing

The exit code is still a skip, so the overall result is not wrong, but
the reported reason is. Someone reading the results could end up
checking the kernel config for drivers that are already there.

Would something like this before the probe be enough?

	setup_ns NS || exit $?

[Severity: Low]
Could this probe in setup_prepare() hide a regression in the feature under
test? It checks for 8021q support by creating probe2 on top of the macsec
device probe1, which is the same stacking that create_stack() does later
with check_err.

If all three drivers are present but creating a VLAN over macsec is broken,
stderr is discarded and the script exits with a skip that says support is
missing. The checked creation of vlan10 in create_stack() is never reached.

Would it be better to create the probe VLAN on probe0, so that 8021q support
is detected independently of macsec?

> +	ip -n "$NS" link del dev probe0
> +}
> +
> +create_stack()
> +{

[ ... ]

> +	ip -n "$NS" link add link lower0 name macsec0 type macsec encrypt off
> +	check_err $? "failed to create macsec0"

[ ... ]

> +mtu_get()
> +{
> +	ip -n "$NS" link show dev "$1" | sed -n 's/.* mtu \([0-9]*\).*/\1/p'
> +}

[ ... ]

> +mtu_shrink()
> +{
> +	local overhead macsec_mtu expected
> +
> +	RET=0
> +	create_stack
> +
> +	overhead=$((1500 - $(mtu_get macsec0)))

[Severity: Medium]
Can the script exit 0 here without completing any test case?

If creating macsec0 fails in create_stack(), check_err only records that in
RET and the function carries on. mtu_get then prints nothing for macsec0, and
the assignment above expands to:

	overhead=$((1500 - ))

That is a bash arithmetic syntax error. In a non-interactive script it
discards the running top-level command, which is tests_run, and execution
resumes at:

	exit "$EXIT_STATUS"

RET is only merged into EXIT_STATUS in log_test() in lib.sh:

	EXIT_STATUS=$(ksft_exit_status_merge $EXIT_STATUS $RET)

As log_test() was never reached, EXIT_STATUS is still 0 and the run would be
reported as a pass, with the remaining cases skipped.

mtu_shrink_below_vlan_hlen() has the same unguarded expression.

The commit message says "Setup commands and intermediate state are checked
with check_err so a failed setup cannot alias the expected result." Does that
hold for this path?

Could the MTU be validated before the arithmetic, or could the test call
log_test and return when create_stack fails?

> +	ip -n "$NS" link set dev lower0 mtu 1400
> +	check_err $? "failed to shrink lower0"

[Severity: Low]
Would a smaller shrink be worth adding as well? The commit "vlan: fix MTU
propagation over macsec" changes two things: the scheduling condition in
vlan_device_event() and the clamp target in vlan_dev_work().

The scheduling condition went from:

	if (vlandev->mtu <= dev->mtu)

to:

	if (vlandev->mtu <= max_mtu)

Every macsec propagation case here reduces the macsec MTU by far more than
VLAN_HLEN (1468 to 1368, or 1468 to 2), so the old condition would still
schedule the work. A kernel with only the vlan_dev_work() half of the fix,
such as an incomplete backport, would pass all four tests.

Shrinking lower0 from 1500 to 1496 would cover the other half. macsec0
becomes 1464 and vlan10 has to drop from 1464 to 1460, but the old condition
skips the update because 1464 <= 1464.

[ ... ]

> +mtu_shrink_below_vlan_hlen()
> +{

[ ... ]

> +	overhead=$((1500 - $(mtu_get macsec0)))
> +	ip -n "$NS" link set dev lower0 mtu $((overhead + 2))
> +	check_err $? "failed to shrink lower0"

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but what
happens when the lower MTU goes below the macsec overhead, just under the
smallest value tested here?

drivers/net/macsec.c:macsec_notify() {
    ...
			unsigned int mtu = real_dev->mtu - (m->secy.icv_len +
							    macsec_extra_len(true));

			if (dev->mtu > mtu)
				dev_set_mtu(dev, mtu);
    ...
}

With the default ICV length the overhead is 32 bytes. A lower MTU of 20 makes
this subtraction wrap to 4294967284, so dev_set_mtu() is skipped. macsec0
keeps its old MTU, no NETDEV_CHANGEMTU is raised for it, and a VLAN stacked
on it is not clamped either.

macsec_change_mtu() has the same wrapping subtraction, so its upper bound
check does not reject oversized values in this state:

	if (macsec->real_dev->mtu - extra < new_mtu)
		return -ERANGE;

macsec_newlink() does saturate the same calculation at 0. Should the notifier
and macsec_change_mtu() do the same, with a test case for a lower MTU below
the overhead?

[ ... ]

> +mtu_limit_no_wrap()
> +{

[ ... ]

> +	# macsec accepts MTUs below VLAN_HLEN (min_mtu is 0). The VLAN limit
> +	# must saturate at 0 instead of wrapping around, both for manual MTU
> +	# changes and at creation time.
> +	ip -n "$NS" link set dev macsec0 mtu 2

[ ... ]

> +	! ip -n "$NS" link set dev vlan10 mtu 9000 2>/dev/null
> +	check_err $? "vlan10 mtu 9000 accepted, expected rejection"

[Severity: Low]
Does requesting 9000 show that the manual-change limit saturates at 0, as the
comment above says? It detects the unsigned wrap, but with macsec0 at MTU 2
it would also be rejected if the limit were wrongly 2.

That could happen if vlan_dev_change_mtu() compared against real_dev->mtu
without subtracting VLAN_HLEN. The vlan20 creation check below would not
catch it, since vlan_newlink() computes its limit at a separate call site.

Would requesting MTU 1 on vlan10 be a better fit? It tests the zero boundary
and still catches the wrap.

> +
> +	ip -n "$NS" link add link macsec0 name vlan20 type vlan id 20
> +	check_err $? "failed to create vlan20"

[Severity: Medium]
This isn't a bug introduced by this patch, but does the legacy ioctl creation
path also need the macsec limit? This test only creates VLANs through
netlink, where vlan_newlink() uses vlan_max_mtu(real_dev).

The ioctl path, vlan_ioctl_handler()->register_vlan_device() via
ADD_VLAN_CMD, copies the lower device MTU directly:

net/8021q/vlan.c:register_vlan_device() {
    ...
	new_dev->mtu = real_dev->mtu;
    ...
}

Over a macsec device with MTU 1468, the VLAN gets 1468 this way. Netlink
creation would assign 1464, and vlan_dev_change_mtu() would reject 1468 with
-ERANGE.

A full-size packet on that VLAN is then 1468 + 4 + 32 = 1504 bytes, which
exceeds a lower MTU of 1500 and is dropped by the transmit length check in
macsec:

	if (skb->len - ETH_HLEN > macsec_priv(dev)->real_dev->mtu) {

Should register_vlan_device() use vlan_max_mtu(real_dev) as well?

> +	defer ip -n "$NS" link del dev vlan20
> +	vlan_mtu=$(mtu_get vlan20)
> +
> +	((vlan_mtu == 0))
> +	check_err $? "vlan20 mtu $vlan_mtu, expected 0"

[Severity: Low]
Can a failed MTU lookup pass as MTU 0 in mtu_limit_no_wrap()? mtu_get()
returns the exit status of sed rather than ip, the result is not checked, and
bash evaluates an empty vlan_mtu as 0 in this comparison.

If ip link show fails for vlan20 after it was created, check_err receives 0
and the case can pass without having seen the VLAN's MTU.

Could this use the existing helper, mtu_is vlan20 0? It does a string
comparison and would reject empty output.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225095644.186852-1-xiaolinkui%40126.com
