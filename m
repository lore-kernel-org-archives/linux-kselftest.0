Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967717;
	b=lJriBuXSki3hL5KOTyl73F665qDoCAu/qQoJeeopwrzAJMymxGLwYcsEbZjbn8wGuW0q
	 MyS/eC8i811OuN2UiBdznKi+6FhoaWLMmh9KbTJc93hoyRZ8vYI3gML01yX9BcnWoT9bw
	 oj7u9dxqRmQIIZrmcq/H2wak+BD/jJH0LLsCjP0frbTGiNJAVqV/ZMlrmwAz09cEyY7yl
	 Rb7OGu3Uv0STLeDmzR8b5kjQfM+GZvGqoaINGWLpv3j4Rm1I5SzmycTC1k+eDznUjsodz
	 OtDghMnXeeIErVFYwy41jd4tO/z0Eov5s0sxlsoXKWUuWnzkzTenYs0gpExbNotrYDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967717;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eVliK9CiACuk/8yVIdxkkf80rCFxc+QG8c6fTM/nDRk=;
	b=0KpxmZtu6Nd9cHvCUgfyI7MYZ9BG61BDMEja+fuA0mcyoo/o/YqGtEA35uFvg41IQPi+
	 0PwC9tDBwBH1ehFJSq+gYleRe8qbEiy9OxZcFmd313EQaTNWCRvNB96iKCfbXOWXesmxO
	 O5bGu8LpynXC6VC9JhFvTv8Yui/IpIc3jVsc82VpB+bZwDZwPVdpbL/5fO6ZvlW5y2nMD
	 Nn6GWcl6Tw0urgc1HrJ3FuAlrdLQySWOgkyuFLO9neMe8clS7pjJKVIrcCy0S6hkh+p+Z
	 +5IHOudiBJpvpPLEBd5YmeihUyydMckk+gRA8a1B4L0HE4IP3F3atOzdbwN31dX/LTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=tBpmRZoo;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF09606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=tBpmRZoo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797967713; x=1798226913;
	bh=eVliK9CiACuk/8yVIdxkkf80rCFxc+QG8c6fTM/nDRk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=tBpmRZook0lj6to9yabpP6pkot063BKyNskGxfkOhNIX7l5x0ttGOK5hB3rs+kE2N
	 hQfywYkPa44HTzmo6V5HzFsP9gcHx3i7PIZ99XMKaKP5SfdfcZin/rLUSrJ5hf0mjJ
	 RUqLoeX7wzNrZtbhwlMO5uCxJ3bD3aMW8Rslav5qUZjWJqmYE7xThpSx9I626R2QxG
	 WwjS2PpXaUuPieYgpyQTj1fQgtstozkAeN0+MqK6mGAUYdKiPr2yIHYXE9mVOJko+x
	 3duNgmAcAn831uiszALz4tg3Iv7tZZj3WEWMSJe1tnMRHEZySA5oV1KGVurgyYsHwE
	 N2mnDQQR4kpog==
Date: Tue, 22 Dec 2026 19:28:30 +0000
To: netdev-bot+sashiko@kernel.org
From: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/2] ipv6: ping: validate flowlabel ownership
Message-ID: <GK6UiISXDMXQ6mKmyPIuSoTLN1kFQ1RYEXptLL3G01fx-cJGOUFeWYj9tF-a7hOFauaWL6wNzzYH8z69p37uCDOIywMWFYP-BXZ79HLiyuM=@proton.me>
In-Reply-To: <179787644381.3147.12786790409569041559@kernel.org>
References: <179752922044.186053.14700198201617141523@proton.me> <179787644381.3147.12786790409569041559@kernel.org>
Feedback-ID: 167971190:user:proton
X-Pm-Message-ID: d66e2a567fdfe8f03e092efa5491c29de2a6972c
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable





On Tuesday, December 22nd, 2026 at 3:07 AM, netdev-bot+sashiko@kernel.org <=
netdev-bot+sashiko@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1 (1)
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] ping_v6_sendmsg() checks ownership with fl6_sock_lookup() and
>   then immediately drops the reference with fl6_sock_release()=E2=80=
=A6
> - [Low] The new check in ping_v6_sendmsg() (net/ipv6/ping.c:140-147) is
>   not limited to the cmsg or sockaddr paths.
>=20
> Pre-existing issues:
> - [Low] The comment in ping_v6_sendmsg() (net/ipv6/ping.c:134-136) says
>   'Changes to txoptions and flow info are not implemented, yet.
>=20
> --
>=20
> ipv6: ping: validate flowlabel ownership
>=20
> This patch adds a flowlabel ownership check to ping_v6_sendmsg(). It
> calls fl6_sock_lookup() after ip6_datagram_send_ctl() and returns -EINVAL
> on lookup errors. The reference is dropped right away because ping does
> not use the flowlabel's transmit options.
>=20
> > diff --git a/net/ipv6/ping.c b/net/ipv6/ping.c
> > index 6e90d0bf9f3da..07f6f2e11af3c 100644
> > --- a/net/ipv6/ping.c
> > +++ b/net/ipv6/ping.c
> > @@ -137,6 +137,15 @@ static int ping_v6_sendmsg(struct sock *sk, struct=
 msghdr *msg, size_t len)
> >  =09=09ipc6.opt =3D NULL;
> >  =09}
> >
>=20
> [Severity: Low]
> This issue was already there before this patch. The comment just above
> this point in ping_v6_sendmsg() reads:
>=20
> =09/* Changes to txoptions and flow info are not implemented, yet.
> =09 * Drop the options.
> =09 */
> =09ipc6.opt =3D NULL;
>=20
> Only ipc6.opt is dropped. For an IPV6_FLOWINFO cmsg,
> ip6_datagram_send_ctl() still writes fl6->flowlabel and sets ipc6.tclass:
>=20
> =09fl6->flowlabel =3D IPV6_FLOWINFO_MASK & *(__be32 *)CMSG_DATA(cmsg);
>=20
> Both values are applied later through ip6_make_flowinfo(). The new check
> below only makes sense because of that.
>=20
> Could the comment be narrowed to txoptions while this code is being
> touched?
>=20
> > +=09if (fl6.flowlabel & IPV6_FLOWLABEL_MASK) {
>=20
> [Severity: Low]
> This check is not limited to the sockaddr or cmsg paths. On a connected
> send with no msg_name, fl6.flowlabel comes from np->flow_label:
>=20
> =09} else {
> =09=09...
> =09=09daddr =3D &sk->sk_v6_daddr;
> =09=09fl6.flowlabel =3D np->flow_label;
> =09}
>=20
> In that case udpv6_sendmsg() does not check np->flow_label again. It only
> does the lookup inside the msg_controllen block:
>=20
> =09if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
> =09=09flowlabel =3D fl6_sock_lookup(sk, fl6->flowlabel);
>=20
> For connected sockets, the label is checked once at connect time in
> ip6_datagram_dst_update(). That check passes when fl6_sock_lookup()
> returns NULL, which happens while the netns flowlabel_has_excl is 0.
> ipv6_flowlabel_get() sets that flag, and nothing clears it:
>=20
> =09WRITE_ONCE(sock_net(sk)->ipv6.flowlabel_has_excl, 1);
>=20
> Take a ping socket with IPV6_FLOWINFO_SEND that connects with a label it
> doesn't own while the netns has no exclusive labels. If another socket in
> the netns later creates an exclusive label, will plain send() calls on
> the connected ping socket start failing with EINVAL? A connected UDPv6
> socket set up the same way keeps working.
>=20
> The stricter behaviour may be intended. The commit message starts with
> "Unlike UDPv6" and has a Fixes: tag, though. Should it mention this
> change for connected sockets?
>=20
> > +=09=09struct ip6_flowlabel *flowlabel;
> > +
> > +=09=09flowlabel =3D fl6_sock_lookup(sk, fl6.flowlabel);
> > +=09=09if (IS_ERR(flowlabel))
> > +=09=09=09return -EINVAL;
> > +=09=09fl6_sock_release(flowlabel);
>=20
> [Severity: Medium]
> The reference is dropped here. That happens before
> ip6_sk_dst_lookup_flow(), lock_sock(), ip6_append_data() and
> icmpv6_push_pending_frames() use fl6.flowlabel. Can the label change
> owner in that window?
>=20
> ip6_append_data() calls ping_getfrag(), which copies the user payload:
>=20
> =09if (!csum_and_copy_from_iter_full(to, fraglen, &pfh->wcheck,
> =09=09=09=09=09  &pfh->msg->msg_iter))
>=20
> That copy can fault and sleep for as long as the caller arranges, for
> example on userfaultfd-backed memory. While the send is stalled, this
> sequence looks possible:
>=20
> ping_v6_sendmsg()
>   fl6_sock_lookup()     /* ownership check passes */
>   fl6_sock_release()    /* reference dropped */
>   ip6_append_data()
>     ping_getfrag()      /* blocks on the user copy */
>=20
>                         other thread: IPV6_FL_A_PUT -> fl_release()
>                         after linger: ip6_fl_gc() frees the label
>                         other socket: allocates it with IPV6_FL_S_EXCL
>=20
>   send resumes, packet carries the other socket's exclusive label
>=20
> ip6_fl_gc() only frees labels that have no users:
>=20
> =09if (atomic_read(&fl->users) =3D=3D 0) {
>=20
> udpv6_sendmsg() holds its reference until after transmission:
>=20
> out_no_dst:
> =09fl6_sock_release(flowlabel);
>=20
> rawv6_sendmsg() and l2tp_ip6_sendmsg() do the same.
>=20
> Could the reference be kept in a local variable and released on each
> return path after release_sock() and dst_release()?
>=20
> The commit message says "Release the reference immediately since ping
> does not use the flowlabel's transmit options". That holds for the
> options, but the label value is used right up to transmission.
>=20
> > +=09}
> > +
>=20
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/179752922044.186053.14700198201617141523%40proton.me
>=20

I'll address the flowlabel lifetime issue and review the connected socket b=
ehavior in v2.

Thanks,
Lee

pw-bot: cr
