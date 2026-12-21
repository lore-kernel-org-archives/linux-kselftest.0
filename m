Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876445;
	b=aYOxIL0x+5FZUn4RLUZRTMet2kjcxwswO1fsnqdgZtvfHYhw1TkbrmJ989V50aQyQCU1
	 faCO+JVw2kqZ13OzPzHz/kmEh2ssHbzrln2f27zbjPo+ekyEWans0BwOc2rs65vjyVhIU
	 E+J1ArHMg3rR4eaBVnOP3qv31ooB+T+uLxce4+oy57zE3IjShgQt2GslI4+poN9eadPw/
	 vDvdcHef8p0HBF3wM+g4l4df0I2wvB6nVIt8lP09udBM6sVyTyplkMpIdDocUxXBNRUsf
	 JSnMs7IuIK+qQGZXR5Fv6kTDCXEaEY5tm8cA4gJqBGFz0jFmY+yJ9QeZ/LlY0KtBvVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876445;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eRzRjcFUzfPP+XZr3iphkf0F/agagxdGQvgJyoDB0kk=;
	b=bn2hbg65ebSl0MkFIS9Zs22bc30JXP2dqanpVD/ovr0EP8ghENsd92l5pxE6dAwor+rB
	 R5wIRCNm9i7JK/IMDyD0yL5I/5Y2C7TTSjwqLEPKtZXgLG1LOWXp140/+RlwGXANTfwOO
	 mGOjz+ZowdS38mWgHofRGbqTU0xXlhMLk37np6Vwno0T2UzRiKxT5InKe7k+WLW/rLMRf
	 qwF82Hkjc0LgvXpDJCj1fYwqTGYbaK0hbmuDT1+XjJFKsXiSoRyhqt0jKyOOJJgDY+TYv
	 D6SupNarUcuwYSgPiO4DRKbMVwCPkr2gkqE7GeJr6RccJjy8xKBC8uXu3pRD1svhCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFm91ZVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4017C606A64E;
	Mon, 21 Dec 2026 18:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFm91ZVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491601F000DB;
	Mon, 21 Dec 2026 18:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876444;
	bh=eRzRjcFUzfPP+XZr3iphkf0F/agagxdGQvgJyoDB0kk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZFm91ZVuVctvYWLwbg71OhW6jmL9/sxwEaEe/834pybbFfS95gu2cPV7EQtV8T8wj
	 bLLcAH9J/PKK+8EUjudon9Oh2Wv5iog/qC7xcWqNeU+KdWk1u/w0DbeK1TtrhxvYZL
	 jFKualrkPNTT/6IYQghue+gzQZ61fidFAebMY34JMVWUnRfqYNHLasNrEzjQ7M/cqq
	 LaZR5nDOfRlqU6B5rsyuXnxWocONFAsUnhYW6FKxFSfUTfzqUfzIj+Ae7to3gph9i8
	 EG4BWriacXCHJuxqh1wazXFt3bLvEJq2uK1Z9QcB1q8NVcbU6wsjeHFPPhAbOE8WMx
	 biDrAda3IrLHQ==
Subject: Re: [PATCH net 1/2] ipv6: ping: validate flowlabel ownership
From: netdev-bot+sashiko@kernel.org
To: leegun25@proton.me
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 18:07:23 +0000
Message-ID: <179787644381.3147.12786790409569041559@kernel.org>
In-Reply-To: <179752922044.186053.14700198201617141523@proton.me>
References: <179752922044.186053.14700198201617141523@proton.me>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ping_v6_sendmsg() checks ownership with fl6_sock_lookup() and
  then immediately drops the reference with fl6_sock_release()…
- [Low] The new check in ping_v6_sendmsg() (net/ipv6/ping.c:140-147) is
  not limited to the cmsg or sockaddr paths.

Pre-existing issues:
- [Low] The comment in ping_v6_sendmsg() (net/ipv6/ping.c:134-136) says
  'Changes to txoptions and flow info are not implemented, yet.

--

ipv6: ping: validate flowlabel ownership

This patch adds a flowlabel ownership check to ping_v6_sendmsg(). It
calls fl6_sock_lookup() after ip6_datagram_send_ctl() and returns -EINVAL
on lookup errors. The reference is dropped right away because ping does
not use the flowlabel's transmit options.

> diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
> index 6e90d0bf9f3da..07f6f2e11af3c 100644
> --- a/net/ipv6/ping.c
> +++ b/net/ipv6/ping.c
> @@ -137,6 +137,15 @@ static int ping_v6_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  		ipc6.opt = NULL;
>  	}
>  

[Severity: Low]
This issue was already there before this patch. The comment just above
this point in ping_v6_sendmsg() reads:

	/* Changes to txoptions and flow info are not implemented, yet.
	 * Drop the options.
	 */
	ipc6.opt = NULL;

Only ipc6.opt is dropped. For an IPV6_FLOWINFO cmsg,
ip6_datagram_send_ctl() still writes fl6->flowlabel and sets ipc6.tclass:

	fl6->flowlabel = IPV6_FLOWINFO_MASK & *(__be32 *)CMSG_DATA(cmsg);

Both values are applied later through ip6_make_flowinfo(). The new check
below only makes sense because of that.

Could the comment be narrowed to txoptions while this code is being
touched?

> +	if (fl6.flowlabel & IPV6_FLOWLABEL_MASK) {

[Severity: Low]
This check is not limited to the sockaddr or cmsg paths. On a connected
send with no msg_name, fl6.flowlabel comes from np->flow_label:

	} else {
		...
		daddr = &sk->sk_v6_daddr;
		fl6.flowlabel = np->flow_label;
	}

In that case udpv6_sendmsg() does not check np->flow_label again. It only
does the lookup inside the msg_controllen block:

	if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
		flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);

For connected sockets, the label is checked once at connect time in
ip6_datagram_dst_update(). That check passes when fl6_sock_lookup()
returns NULL, which happens while the netns flowlabel_has_excl is 0.
ipv6_flowlabel_get() sets that flag, and nothing clears it:

	WRITE_ONCE(sock_net(sk)->ipv6.flowlabel_has_excl, 1);

Take a ping socket with IPV6_FLOWINFO_SEND that connects with a label it
doesn't own while the netns has no exclusive labels. If another socket in
the netns later creates an exclusive label, will plain send() calls on
the connected ping socket start failing with EINVAL? A connected UDPv6
socket set up the same way keeps working.

The stricter behaviour may be intended. The commit message starts with
"Unlike UDPv6" and has a Fixes: tag, though. Should it mention this
change for connected sockets?

> +		struct ip6_flowlabel *flowlabel;
> +
> +		flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
> +		if (IS_ERR(flowlabel))
> +			return -EINVAL;
> +		fl6_sock_release(flowlabel);

[Severity: Medium]
The reference is dropped here. That happens before
ip6_sk_dst_lookup_flow(), lock_sock(), ip6_append_data() and
icmpv6_push_pending_frames() use fl6.flowlabel. Can the label change
owner in that window?

ip6_append_data() calls ping_getfrag(), which copies the user payload:

	if (!csum_and_copy_from_iter_full(to, fraglen, &pfh->wcheck,
					  &pfh->msg->msg_iter))

That copy can fault and sleep for as long as the caller arranges, for
example on userfaultfd-backed memory. While the send is stalled, this
sequence looks possible:

ping_v6_sendmsg()
  fl6_sock_lookup()     /* ownership check passes */
  fl6_sock_release()    /* reference dropped */
  ip6_append_data()
    ping_getfrag()      /* blocks on the user copy */

                        other thread: IPV6_FL_A_PUT -> fl_release()
                        after linger: ip6_fl_gc() frees the label
                        other socket: allocates it with IPV6_FL_S_EXCL

  send resumes, packet carries the other socket's exclusive label

ip6_fl_gc() only frees labels that have no users:

	if (atomic_read(&fl->users) == 0) {

udpv6_sendmsg() holds its reference until after transmission:

out_no_dst:
	fl6_sock_release(flowlabel);

rawv6_sendmsg() and l2tp_ip6_sendmsg() do the same.

Could the reference be kept in a local variable and released on each
return path after release_sock() and dst_release()?

The commit message says "Release the reference immediately since ping
does not use the flowlabel's transmit options". That holds for the
options, but the label value is used right up to transmission.

> +	}
> +

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179752922044.186053.14700198201617141523%40proton.me
