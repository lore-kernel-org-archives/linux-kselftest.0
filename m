Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884829;
	b=HmZuoyHlO0DhGnGuO5QM+I04O7fsTg3QMvuAKDpcZ54zgxAe0JStl2V9RNoNfm7FN6YN
	 sNvBzl9EuZ5FjqkPf6sZdiFkPY8htN/VNoJEDe8EXqDFqpB/tJPRJfAqiLaOLZwk/8qBI
	 eqKMu/VwFXkfvFatXQAK35HXTuQiO/hwnTbvaymEm2+E02X0sZgFMUIRN+sEWJHiCLtkW
	 uNDGuCEeoB0nsb7DWHomkBgub9ZbRBbgVD9+XhGXhSDsOihUFw1R862i96sE3nQwhK7P9
	 8Kojn+NgoAzUTzDPmVVysbcFyaCYV8WUQ26zGz5ygfAYJa1f8//OwtljyxNbxrpiWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884829;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Acll7W4Pj5/FF6Gmy93ZRQKchduErGeVC1cW8OSKi7w=;
	b=2oszNi1DumFjSURXsJi/kQ4rPXosyV/inEJw8z/NA0KmENP/lDeVH6SR1N8wNTIqMK9l
	 rLK1wFLAp0kORQJp7zzYQDjgKrv+dm4e/Uedwg1O1djLABs6m1EjCms6UVnDcFbsoSMHr
	 Mf3oeEiuXKFOPSiyUmEsFdU/4VriGDHnOnobTydS+t+ew9tJr4Mo5w/v3Mrt0olbZTrNA
	 LYVycPTnIvjvTb+GFOxUV5CNOrPtr3NIEBarTZNL8lrlNu++b5s5qtSJIvsgYtLdTqsTS
	 3zdgex5RjiCj3dI+NmZAgfUgeVpUqW0cIog/5mKPbIGdMuqPS962Q6PARNJi66Lu2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AX37jkfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF287606A338;
	Thu, 10 Dec 2026 06:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AX37jkfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DEE1F0092B;
	Thu, 10 Dec 2026 06:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796884829;
	bh=Acll7W4Pj5/FF6Gmy93ZRQKchduErGeVC1cW8OSKi7w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AX37jkfMp+sKLCNfNaY6tV7nMn4NjzbXDiiKk96TTZJWMI/+Uti+E/sg0J1bLmUnl
	 boM4W6NlvvLtyycq4PEnPrnvctxD/3tQ+pTsllp02rqy8sY7P3pxYX+8fTEL0zNT9d
	 r1wz6IF06hMTBXrjmwvMtF7vjACulmCvzSIUs91AQuKv0JXarSAQICItagBVgAeHw5
	 huk6SL1aUvpX77ylLuYSqTc0nVzJEk5BbtW4pOspvaDIYC11vd2uqdisgpdiSqSI7i
	 cEi20oGh3ce3DvyWLCmj736uLrg3z4piQa7/ImH8j/p3LIxzci3NNolxd842r6OBfe
	 d8yGwW8AFL7tA==
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit
 to cover ERSPAN and keyed ip6gretap
From: netdev-bot+sashiko@kernel.org
To: littlesmilingcloud@gmail.com
Cc: netdev@vger.kernel.org, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, horms@kernel.org, dsahern@kernel.org,
 willemb@google.com, idosch@nvidia.com, fw@strlen.de, u9012063@gmail.com,
 mvohra@vmware.com, matthias.may@westermo.com, mazin@getstate.dev,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 06:40:28 +0000
Message-ID: <179688482825.3148.4206522565918019949@kernel.org>
In-Reply-To: <20261208033824.215908-6-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-6-littlesmilingcloud@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch changes the selftest's exit-code contract, and the
  commit message does not mention it.
- [Low] The commit message body contains series-revision and review-round
  material that will mean nothing in permanent git history: "passed on…
- [Low] The IPv4 ERSPAN variant (tos_ttl=cos) configures the erspan
  device with a fixed outer `tos 0x20 ttl 64` (setup(), lines 108-111).
- [Low] check_cos() reads the capture with a plain command-substitution
  assignment, `match=$(tcpdump -nr "$pcap" "${ip}[$offset] >> 5 = $cos"…

--

selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap

This commit extends l2_tos_ttl_inherit.sh to cover keyed ip6gretap and
ERSPAN v1/v2 over IPv4 and IPv6. It checks outer TOS/TTL inheritance and
the ERSPAN COS. It also rewrites the capture logic to build tcpdump
filters from the headers in each case, and saves the packet to a pcap
file for inspection.

Link: https://lore.kernel.org/netdev/10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com/

> The existing 72 cases passed on the tested base (3a3cf3118f1f) and
> with v8. On that base the new cases reported two inheritance failures
> on keyed ip6gretap, four inheritance failures on ip6erspan, and four
> COS failures for each outer family when the inner family differed. All
> 28 new checks passed with v8. On net-next d61ae230f2f0, the
> base passed 86/100 and the full v9 series passed 100/100.

[Severity: Low]

This isn't a bug, but the v8 and v9 references won't mean anything once
this is in git history. Could the version-specific test results go below
the --- line or into the cover letter?

The changelog also doesn't say which kernel changes the new checks need
in order to pass. These are the earlier patches in this series:

  erspan: take the COS from the mirrored frame, not from the tunnel family
  ip6_gre: classify the inner packet once on transmit
  ip6_gre: use the inner protocol for ip6erspan xmit and the MTU floor

Could those be named? Someone backporting only this selftest would then
know why 14 of the 100 checks fail without them.

> diff --git a/tools/testing/selftests/net/l2_tos_ttl_inherit.sh b/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
> index f11756e7df2f9..64afc91531153 100755
> --- a/tools/testing/selftests/net/l2_tos_ttl_inherit.sh
> +++ b/tools/testing/selftests/net/l2_tos_ttl_inherit.sh

[ ... ]

> @@ -104,6 +121,7 @@ setup() {
>  	# Create netns NS0 and NS1 and connect them with a veth pair
>  	ip netns add "${NS0}"
>  	ip netns add "${NS1}"
> +	ERR=1
>  	ip link add name veth0 netns "${NS0}" type veth \
>  		peer name veth1 netns "${NS1}"

[ ... ]

> @@ -111,53 +129,57 @@ setup() {

[ ... ]

> +	if ! error=$(add_tunnel "$NS0" tep0 "$kind" "$addr1" "$addr2" "$@" 2>&1); then
> +		case "$type" in
> +		gre-key|erspan1|erspan2)
> +			case "$error" in
> +			*"not supported"*|*"Unknown device type"*|*"is unknown"*)
> +				skip_variant=true
> +				printf '   SKIP │ %s\n' "$error"
> +				return
> +				;;
> +			esac
> +			;;
> +		esac
> +		echo "$error" >&2
> +		exit 1
>  	fi
> +	add_tunnel "$NS1" tep1 "$kind" "$addr2" "$addr1" "$@"

[Severity: Medium]

Does this change the exit code when the environment lacks a needed
driver?

Before this patch, ERR=4 was set once at the top of the script and only
overwritten after all the loops. A set -e abort in setup(), or a SIGINT
through interrupted(), therefore exited with 4 (skip). setup() now sets
ERR=1 right after ip netns add, so those same paths exit with 1 (fail).
That includes Ctrl-C.

The new skip handling after add_tunnel() only covers gre-key, erspan1
and erspan2. For gre, vxlan and geneve, a "not supported" or "Unknown
device type" error falls through to exit 1.

The only module guard for the existing cases is in the main loop:

	if ! modprobe "$type" 2>/dev/null; then

For type=gre this loads gre.ko, the GRE demux (gre-y := gre_demux.o). It
does not load ip_gre or ip6_gre.

Take a kernel with CONFIG_NET_IPGRE_DEMUX but with CONFIG_NET_IPGRE=n or
CONFIG_IPV6_GRE=n. Wouldn't gretap or ip6gretap creation fail here and
exit 1, so that none of the later vxlan, geneve and ERSPAN cases run?

The same seems to apply to a missing veth or 8021q driver, and to
CONFIG_IPV6=n for the outer=6 address setup.
tools/testing/selftests/net/config enables all of these, so standard
netdev CI should not hit this. Partial-config kernels would.

The final block also changes:

	if $failed; then
		ERR=1
	elif $tested; then
		ERR=0
	else
		ERR=4
	fi

A run where no case executed now reports skip instead of pass. That may
be an improvement. Could the commit message mention these exit-code
changes?

[ ... ]

> @@ -189,6 +211,91 @@ setup() {

[ ... ]

> +# Query the same captured request even when its COS differs from the expected one.
> +check_cos()
> +{
> +	local outer=$1 ip=ip offset=30 cos match
> +	if [ "$outer" = 6 ]; then
> +		ip=ip6
> +		offset=50
> +	fi
> +	# Outer IP (20 or 40), GRE with sequence (8), third ERSPAN byte.
> +	# Try the expected value first; decode other values for the failure message.
> +	for cos in 5 0 1 2 3 4 6 7; do
> +		match=$(tcpdump -nr "$pcap" "${ip}[$offset] >> 5 = $cos" 2>/dev/null)

[Severity: Low]

Can a tcpdump read failure here abort the whole script?

set -e is active, and check_cos() is called as a plain command. An
assignment-only command takes the exit status of its command
substitution. If tcpdump -r exits non-zero, the script exits with ERR=1
from inside check_cos(). The table is left unfinished and the remaining
cases don't run.

The non-COS path in verify() reads the same capture through a pipeline:

	out=$(tcpdump -n -v -r "$pcap" 2>/dev/null | head -n 1)

There the exit status comes from head, so the same failure gives an
empty result and a "FAIL" row. Should the two reads handle errors the
same way, for example with match=$(...) || true?

Whether this triggers depends on the environment. One case could be a
confined tcpdump, such as an AppArmor profile that won't let it open the
mktemp path. I could not confirm that from the tree.

> +		if [ -n "$match" ]; then
> +			if [ "$cos" = 5 ]; then

[ ... ]

> @@ -207,143 +314,34 @@ verify() {

[ ... ]

> +	if [ "$tos_ttl" = cos ]; then
> +		check_cos "$outer"
> +		return
> +	fi

[Severity: Low]

setup() gives the IPv4 ERSPAN cos variant a fixed outer TOS. The aim is
to tell an inner-derived COS apart from an outer-derived one:

	if [ "$tos_ttl" = "cos" ]; then
		# The COS must follow the inner DS field even with fixed outer TOS.
		test_tos=0x20
		test_ttl=64
	fi

This path returns right after check_cos(), so the captured outer header
is never checked for TOS 0x20 and TTL 64. Suppose the fixed TOS were not
applied and the outer TOS ended up as 0xb8. A COS taken from the outer
header would then also be 5. Wouldn't check_cos() still print "COS 5 OK"?

The new main loop also runs only one mode per outer family:

		tos_ttl=inherit
		[ "$outer" = 6 ] || tos_ttl=cos
		skip_variant=false
		for inner in 4 6; do

As a result:

  IPv4 ERSPAN outer TOS/TTL inheritance is never exercised.
  IPv6 ERSPAN with a fixed tclass is never exercised.
  In the IPv6 runs the outer TC equals the inner DS (0xb8), so the COS
  check can't tell inner from outer there either.
  None of the new types sends the ARP ('other') payload.

This covers less than the header comment says. The comment has "Check
outer TOS and TTL, and the COS in the ERSPAN header", and it keeps the
existing lines about 'other'(ARP) payloads and forced outer fields.
Could the cos variant also check the fixed outer fields, or could the
header comment be narrowed?

> +	out=$(tcpdump -n -v -r "$pcap" 2>/dev/null | head -n 1)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208033824.215908-1-littlesmilingcloud%40gmail.com
