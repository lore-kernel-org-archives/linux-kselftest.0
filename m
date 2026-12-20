Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727386;
	b=VQ16wIEbhocVBvbpLaI8/6ZqpJR6ks4lAt//2lym+TPonPwX0VcQKHUcKgfItH66HlFy
	 nqlB8OIhxQq5oWmuTwGg9hQWQ6g5858ArRcYxQ0JmZfGzutTnd9fPtXiunOiOTafLf0lk
	 mj9cEt+LA1uq6Td5XsvhBypzY/qxCA65FiYsZWrykJT9MNYqA5tpezTl1vBrRsuRJhVVf
	 P5MrsT08av2rhUIr3u0wOU97hu2rS93mqn4mBPS98ZsNwyoelD+zI2zQngzJ+Qntv6ohC
	 ECQ/5FvIpaD+uhKrEpclhUcx6iQYcB0rJD8hILb4UstZs1YoFBTf4VpIuZGk3Ct2YvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727386;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SJ5U+UxRzL3lgEtZ0dkxU+LcowVUPT/kNRyTYL6BOIo=;
	b=NQqIp0sWkRd8SFEjpUpZCQvEKL9AyREZSdByWKZTGK3s46+Sos1O8nMyfXXSL+kEecDS
	 MsS9SwFaUhzO8nDP8y9PG2xpBMkEXiDYU8he1dk+tmCwFwAXxgKqKNCxaGsiuWxCaoCGC
	 9BzuAbLNPvMji8GxhG+e+5PkSZUOGrPMR85qKT7lAvmHgz2H4hGlAKG5fQtMHETAYeNUe
	 hYCqS6ULzGQd91+Digc50dq97Sc6M34D5fEp4al59ZMiHDWlp2HUDjQmhKIhhciviSblF
	 m6VthXdj3NkmG+Lxxmyro0WKg+cVYFKlUvCMIZj0dkAoWlU3c2/Q0QRIxjerYWADGiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAI+oxkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEF1606A337;
	Sun, 20 Dec 2026 00:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MAI+oxkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD981F000D9;
	Sun, 20 Dec 2026 00:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727386;
	bh=SJ5U+UxRzL3lgEtZ0dkxU+LcowVUPT/kNRyTYL6BOIo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MAI+oxkHa95jZe+HDAK1BG06AixydKOwABw8j9f57WAzdk/wf4VGBSF03QuWf5hU9
	 cDrAs8jhUbjVnf3sfdwlq+aYu+1CayOxGfM8swXSAxpyins50n/0aPU8UAPJxfNqso
	 mHEKf0on+8phudaygLwiMx/881ZKtRy2H+VMd8RBj0wj0pIFWohS+FMhD9KJSPKdCV
	 vQ105J4U/pYvpgsbfj8XRcIW5dGH/GjUyQv/B8YHAPsjnhbxTakZEse7Ntsq+vH+id
	 ikmdZfMc8zDFPuC7G360mumvTC41+sXHorTNGRYrfyhWiQtO8hrXJRfV41lv7iFHP9
	 RYDd+vW+9gY6g==
Subject: Re: [PATCH net-next v9 2/2] selftests: net: Add
 arp_no_learn_l2_multicast test
From: netdev-bot+sashiko@kernel.org
To: starchang@google.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 dsahern@kernel.org, idosch@nvidia.com, andrew+netdev@lunn.ch, ja@ssi.bg,
 donald.hunter@gmail.com, corbet@lwn.net, rdunlap@infradead.org,
 skhan@linuxfoundation.org, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:43:04 +0000
Message-ID: <179772738464.3147.14700195299737192752@kernel.org>
In-Reply-To: <20261217063105.1117356-3-starchang@google.com>
References: <20261217063105.1117356-3-starchang@google.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests: net: iputils-only arping flags break with Thomas
  Habets arping
- [Low] The new selftest
  tools/testing/selftests/net/arp_no_learn_l2_multicast.sh only tests…

--

selftests: net: Add arp_no_learn_l2_multicast test

This adds a selftest for net.ipv4.conf.<dev>.arp_no_learn_l2_multicast.
With the knob cleared, it checks that a broadcast gratuitous ARP updates an
existing neighbour entry. With the per-interface knob set, it checks that
broadcast ARP neither changes nor creates entries, while requests for local
addresses are still answered and unicast replies are still learned.

> diff --git a/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
> new file mode 100755
> index 0000000000000..a15fcb426e8fa
> --- /dev/null
> +++ b/tools/testing/selftests/net/arp_no_learn_l2_multicast.sh
> @@ -0,0 +1,185 @@

[ ... ]

> +set_knob()
> +{
> +	ip netns exec "${VICTIM_NS}" \
> +		sysctl -qw net.ipv4.conf.veth0.arp_no_learn_l2_multicast="$1"
> +}

[ ... ]

> +send_garp()
> +{
> +	ip netns exec "${ATTACKER_NS}" \
> +		arping -A -c1 -I veth1 "${GW_ADDR}" >/dev/null 2>&1
> +	# A fixed delay, since the negative checks wait for an update that
> +	# must not happen
> +	sleep 0.5
> +}

[Severity: Medium]
The comment above send_garp() reads as if Thomas Habets' arping is
handled. However, all three arping invocations use iputils option
semantics:

 - In Habets' arping, -A does not send an ARP reply. It only filters
   which replies are counted.
 - The interface is normally given with -i rather than -I.
 - The meaning of -w has changed between its releases.

The prerequisite check at the bottom of the script only runs
command -v arping. If the arping in PATH is the Habets one, the test
runs instead of skipping. That is what the package named arping
installs on Debian and Ubuntu.

send_garp() discards both stderr and the exit status. A rejected or
misinterpreted invocation therefore means no gratuitous ARP with
sip == tip ever reaches veth0. The results then look like this:

 - test_disabled() fails, as intended for the positive control.
 - test_bcast_garp_ignored() reports [ OK ] without having exercised
   anything.
 - The "broadcast request does not update entry" check in
   test_bcast_request_answered() also reports [ OK ] without having
   exercised anything.
 - test_bcast_request_answered() and test_bcast_request_no_create()
   report FAIL (no reply) instead of exiting with ksft_skip.

So on those systems the run is a mix of spurious failures and
vacuous passes, which is worse than a clean skip.

Could the script check up front that it has the iputils variant and
exit with ksft_skip otherwise? One way would be to check that
arping -V mentions iputils. Alternatively, the frames could be built
without relying on arping's option parsing at all, for example with
mausezahn or a small raw socket helper.

Either way, the comment above send_garp() should be updated so it no
longer implies the Habets variant is supported.

[Severity: Low]
This isn't a bug, but the test covers only part of what arp_process() and
Documentation/networking/ip-sysctl.rst define for this knob. Would it be
worth extending it?

Every frame comes from arping. That is send_garp() here, plus the plain
requests in test_bcast_request_answered() and
test_bcast_request_no_create(). The victim only ever sees
PACKET_BROADCAST, so the multicast half of the condition is never reached:

net/ipv4/arp.c:arp_process() {
    ...
	l2_bmc_no_learn = (skb->pkt_type == PACKET_BROADCAST ||
			   skb->pkt_type == PACKET_MULTICAST) &&
			  IN_DEV_ARP_NO_LEARN_L2_MULTICAST(in_dev);
    ...
}

set_knob() only writes conf/veth0, and setup() forces conf/all to 0. The
documented rule is that the knob is enabled if either conf/all or
conf/<interface> is set (IN_DEV_ORCONF in
IN_DEV_ARP_NO_LEARN_L2_MULTICAST()), and that is never checked. A case
with conf/all=1 and veth0=0 would cover it.

Forwarding and proxy_arp/pneigh are never configured. That means the
IN_DEV_FORWARD branch of arp_process(), which has its own guard, never
runs:

	if (!l2_bmc_no_learn) {
		n = neigh_event_ns(tbl, sha, &sip, dev);

ip-sysctl.rst also says that proxied requests are still answered, and that
broadcast replies no longer resolve pending (INCOMPLETE) entries. Neither
of these is tested.

The commit message describes the narrower broadcast-only scope accurately,
so this is only a coverage gap. As it stands, a regression in the
multicast, conf/all or proxy paths would still pass all five checks.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217063105.1117356-1-starchang%40google.com
