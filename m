Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996756;
	b=Oo3XsJCtH/SGXofOvvD0vlQ5BDrryjhvNW584DgRdgbHAqcWwhzOarZyLEHAh8B4m7lH
	 utxG74iPunUE7IQy+6DAhiIyQZXOo/TbpI6k6S0FOVKOYZXClbBtt7aoy0ck3KF/dfc94
	 pOJjja8povP7xw1sv4Sdq3Tayaq9SY447iwgIKtiwo4pZJYd+U1NposB5CGMutV7yuXTI
	 5pkTVTypY20aBCk8JT2VChCncQ9vk7Bcr8cZ/DvwN+fpdUk36F0OERKaCNHzf/AN++9Vh
	 M4LhZQrlNQi62uEg17uT+1xPhlZuV7CA3dKQ3MK+5wVQtE4Fl7icxHsU5q2jfVxGihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996756;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fFJjNB/sD79b70CuUPERw/WTXaS9XaP+DJ3weZRAZzk=;
	b=kqYHrb7/Pfk9UUOZd9mkIYBcEnpbPqVjORF7namduPwanaYXxzPqxL11XWMsYqs1RTqM
	 w2l2ECBc22qlojKTjfGEDtNPnIxeqHm//iv0lpwg9v8a/3bWXyFH7Bt6IdeGhWa/ondRr
	 9pQyzvd7SAYaSpYjM3uNWtk7utltey1fKWAa5qzBYAYjgRwMiGBUERRlsIHVPZnjW7shm
	 M89oxGAXtWNrxoF/5r24QVLDOp12ivpj1F+UmT4ia+b+ofUsHL+vFhICvELZ6iQ1TgEwz
	 V4PnoRjbadvt9k8IXkm0cHxKHOsAPDwcETsvIgnmXOcGVi6iTwuH30mv3SaxKgGGzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUWwZ88v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC170606F2AE;
	Wed, 23 Dec 2026 03:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUWwZ88v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21EA1F00AEF;
	Wed, 23 Dec 2026 03:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996756;
	bh=fFJjNB/sD79b70CuUPERw/WTXaS9XaP+DJ3weZRAZzk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RUWwZ88vXFSVNpIEw7ZLMjoXilpuZRkctGGpAcoJZSiUlAL0idCo+/vjOsUf+S2Oq
	 59wVF5Tri3rSgqIttt2Xe6iBNmTnyHzahXKpz8iDGT2f63IxGo3UBBuGEwU9voiAXc
	 S34+mmjFpAV5ecXsvVAvKAgzTkWONQ/4FxwySQ2O0l5T4AsanSAf6AoO8CnIeQoPln
	 ULRYOPXNg268ltEdIpmMtrXWYtyuW9xznHXRZdIGuYl2QEpeBlqNkv3rpgJqwgI/pG
	 nJNTatAFOMfZmeo2sc7O3vWN0ULXwsIPoI7L7PFXJsPdIAWCV4aLwxA5yUZeAjjWB1
	 fefMOgDUuIAOA==
Subject: Re: [PATCH net v8 2/2] selftests: net: add a test for vxlan snooping
 moving a MAC
From: netdev-bot+sashiko@kernel.org
To: ilskdw@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kuniyu@google.com, mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Wed, 23 Dec 2026 03:32:35 +0000
Message-ID: <179799675537.179043.11884867277708005544@kernel.org>
In-Reply-To: <20261218032832.26394-3-ilskdw@gmail.com>
References: <20261218032832.26394-3-ilskdw@gmail.com>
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

- [Low] In tools/testing/selftests/net/test_vxlan_snoop_move.sh,
  `require_command taskset` runs at top level (line 221), before `trap…

--

selftests: net: add a test for vxlan snooping moving a MAC

This adds a selftest for a learning VXLAN device that snoops a known MAC
as it moves between remotes. There are three cases. The first moves the
MAC from an on-link IPv4 remote to one behind a router, with pings pinned
to one CPU through taskset. The second moves it from a global IPv6 remote
to a link-local one, and the third checks that a dynamic entry keeps its
via device.

> diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
> new file mode 100755
> index 0000000000000..e4df6d58768a9
> --- /dev/null
> +++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh

[ ... ]

> +ping_pinned()
> +{
> +	local ns=$1; shift
> +
> +	taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
> +		&> /dev/null
> +}

[ ... ]

> +test_move_behind_router()
> +{
> +	local name="IPv4 move to a remote behind a router"
> +
> +	RET=0
> +
> +	if [[ ! $CPU =~ ^[0-9]+$ ]]; then
> +		log_test_skip "$name"
> +		return
> +	fi

[ ... ]

> +cleanup()
> +{
> +	defer_scopes_cleanup
> +}
> +
> +require_command taskset

[Severity: Low]
Should a missing taskset skip all three cases?

When the command is missing, require_command() in lib.sh exits the whole
script:

tools/testing/selftests/net/lib.sh:require_command() {
	...
	if ! check_command "$cmd"; then
		exit $EXIT_STATUS
	fi
}

This happens before tests_run, so none of the cases run and the script
reports a skip.

Only ping_pinned() uses taskset, and only test_move_behind_router() calls
it. test_move_to_link_local() and test_same_remote_keeps_via() use
ping_ns(), which doesn't need taskset.

Could the taskset check go into the existing skip guard in
test_move_behind_router() instead? For example:

	if [[ ! $CPU =~ ^[0-9]+$ ]] || ! command -v taskset &> /dev/null; then

That way the other two cases still run on systems without taskset.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032832.26394-1-ilskdw%40gmail.com
