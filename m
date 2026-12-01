Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102957;
	b=eUENHkt/AFdInK0XBXSJe7U6Eond5opLWQnRmxJ9pqmooHoW3ER6ofJRjypIBwWuROby
	 H6x3YmulFZuUm6nHLWAKL4L+EEO4a2lHl3GyN9prWLvZ/Tu2cU2E2EMKtS8RD4flzelqk
	 +1xKyeE+VECDu0FzrFtvPdLdUkhIDHqBNNBht1BH+gkCtQ55yER9ppUrrdWh+rX7D2iYC
	 795Jhv1k9eGry/mZ8i3Sv0zifEWePhPe5YjAT2o4NNU/4eZ/kamgrgtrK5MC4NLPL5qTd
	 PAG+3TxXknSXd7AoixVa6Citmw8Q+PRL7rYWKhEPC0bZB5r9rMpySmPj6jlfRI63jHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102957;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3pDCnCyIGXt1LgTnVlqS7jIh+YxmZuh3C7+vVW7hBKo=;
	b=ZY3ar3/gx6+l5m8rehK9nxu8gx2BnfEzsID4T+y7h1Tv7GC8xNOo9Jc6iLT5QG61U7RQ
	 pfGoP2BTw4wg18rO7ZaplEWb0D4HxuimbBW0EMmy2j+WmyT3PKS0Owjo/2xBmNEXV+wYE
	 uB4FK38nfOnpJv+NPzF+6XEQLc/InRQMXeODT73c3/oPzWPHqjp1CdgzYFvSxQc7R9q1U
	 kmhpHl5r9Rn52pxr6X2kNuCXMNv/e7QCeWBNtEh5DF3fL75wPOJH9Hq+4cbH4ZlVpsGJN
	 nqbn/UWK6ceAXJkbiX3vB8Q1z+XfcAITwNS50oTQdgEx4+e0rGqgv6bhmldvBiX7Szg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnXXB7r1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41369606A320;
	Tue,  1 Dec 2026 05:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UnXXB7r1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834711F000C1;
	Tue,  1 Dec 2026 05:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102956;
	bh=3pDCnCyIGXt1LgTnVlqS7jIh+YxmZuh3C7+vVW7hBKo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UnXXB7r1B7qap/MZzGOIXdqmXx4GLslhj6vDBbnNh17sH8eexQVwJZp+LJOIFtBis
	 wFbTdzqds1JJiAAVfNhdHV19K9Ss/zzKp99stsInaUB0mCNqs74Vbz5ekah2zh1y9M
	 Jb8VuSP+6UiTwG7c79+KRjFAWmWbSbfUdZNf+zYYA2DfXKZxiPtrWIU0GntAMWgFsj
	 KGH5s8zENrz36pu2WFVNROrzYnMfPZ85uqCsYsmL1/5Ttj5mCB7N13Y4iEY6Eiieoh
	 3eAYh30UU0DT3eoxahkJM8QQz6WKzbYTjPcD5NKQctNm0EqH3alhdno2UvY7G+c+zJ
	 9W3L6zah8SzwA==
Subject: Re: [PATCH net v2 3/3] selftests: net: Add UDP bind conflict tests
From: netdev-bot+sashiko@kernel.org
To: juanagusnicco@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com,
 willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, tpluszz77@gmail.com, brauner@kernel.org,
 alice.kernel@fastmail.im, kylebot@openai.com, joe@dama.to, leitao@debian.org,
 xudu@redhat.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 05:29:15 +0000
Message-ID: <179610295503.3146.6369544656734538361@kernel.org>
In-Reply-To: <20261130050729.893-4-juanagusnicco@gmail.com>
References: <20261130050729.893-4-juanagusnicco@gmail.com>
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

- [Low] The new selftest tools/testing/selftests/net/udp_bind_conflict.c
  does not run several kernel paths added by the two fixes it is meant…

--

selftests: net: Add UDP bind conflict tests

This adds a new kselftest, udp_bind_conflict, that checks how bind()
handles UDP conflicts in three cases: SO_REUSEPORT sockets, disconnect
via connect(AF_UNSPEC), and devices set by connect(). It also adds the
test to the net selftests Makefile and .gitignore.

> diff --git a/tools/testing/selftests/net/udp_bind_conflict.c b/tools/testing/selftests/net/udp_bind_conflict.c
> new file mode 100644
> index 0000000000000..9a67f58c348ab
> --- /dev/null
> +++ b/tools/testing/selftests/net/udp_bind_conflict.c
> @@ -0,0 +1,228 @@

[ ... ]

> +/* A device that connect() set used to count in the conflict check, so a
> + * socket on another device could bind next to [::]:PORT and overlap it
> + * once it disconnected.
> + */
> +TEST_F(udp_bind_conflict, connect_device_ignored)
> +{
> +	int fd;
> +
> +	fd = udp_bind(self, "::", 0, false);
> +	ASSERT_LE(0, fd);
> +	ASSERT_EQ(0, connect_link_local(fd, self->d0));
> +	ASSERT_EQ(-EADDRINUSE, udp_bind(self, "::", self->lo, false));
> +}

[Severity: Low]
This isn't a bug, but does this test reach the secondary hash half of
the connect() device fix?

Both sockets are bound to the wildcard "::", and there are only two
sockets on the port. inet_use_hash2_on_bind() returns false for
in6addr_any, and hslot->count stays well below 10. That means
udp_lib_get_port() only goes through udp_lib_lport_inuse():

net/ipv4/udp.c:udp_lib_get_port() {
    ...
	if (inet_use_hash2_on_bind(sk) && hslot->count > 10) {
    ...
}

So no socket whose device was set by connect() ever reaches the
udp_bound_dev_if() call in udp_lib_lport_inuse2(). The same goes for
the dif2 comparison in udp_sk_reuseport_match() on that path.
reuseport_scan_hash2 does scan hash2, but its devices are all set
through SO_BINDTOIFINDEX.

The clearing of SOCK_CONNECT_DEV in sock_bindtoindex_locked() doesn't
seem to be covered either:

net/core/sock.c:sock_bindtoindex_locked() {
    ...
	WRITE_ONCE(sk->sk_userlocks, sk->sk_userlocks & ~SOCK_CONNECT_DEV);
    ...
}

The series' disconnect commit describes this as "SO_BINDTODEVICE and
SO_BINDTOIFINDEX drop the record". The only sequence that runs it is
connect() to a link-local peer, then SO_BINDTOIFINDEX, then disconnect.
None of the tests does that:

- disconnect_keeps_device uses an IPv4 socket that never connects, so
  it never has SOCK_CONNECT_DEV set.
- disconnect_keeps_scoped_device gets its device from bind().
- disconnect_clears_connect_device and connect_device_ignored never
  call SO_BINDTOIFINDEX after connect_link_local().

If the line above were removed, wouldn't every test here still pass?

Two branches in __ip6_datagram_connect() are also not reached. The
first is the rollback when ip6_datagram_dst_update() fails:

	err = ip6_datagram_dst_update(sk, true);
	if (err) {
		...
		WRITE_ONCE(sk->sk_bound_dev_if, old_bound_dev_if);
		if (!old_bound_dev_if) {
			...
			WRITE_ONCE(sk->sk_userlocks,
				   sk->sk_userlocks & ~SOCK_CONNECT_DEV);
		}

The second is the multicast branch that takes the device from
mcast_oif:

		if (!sk->sk_bound_dev_if && (addr_type & IPV6_ADDR_MULTICAST))
			ip6_datagram_connect_dev(sk, old_bound_dev_if,
						 READ_ONCE(np->mcast_oif));

The commit message says these tests cover "the two bind conflict fixes
in this series". Could the test add cases for these paths? For example:

- a specific address with more than 10 sockets on the port, where one
  socket's device was set by connect()
- connect(), then SO_BINDTOIFINDEX, then disconnect
- a connect() that fails
- a connect() to a multicast peer

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130050729.893-1-juanagusnicco%40gmail.com
