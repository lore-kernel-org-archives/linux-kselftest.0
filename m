Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841876;
	b=vhAGl2JRZMYG/zEPgcA7OfmpRAdAH5rWQpI4ZYwpPx9bgep8FVaRJBszclmCF4gRxiHo
	 u99hd+2RAZ60PZBLv9RJk3a62bvIWBo3liFp3JEW95ltYV1YHuSCZayVPM2QYnxqw3SrW
	 aqlZh8ebh33MF0HX8BdFDf/o8MrciqQ6N1ASqlkCECfjrtUxQehrrT93h5qxJILR6iXqp
	 mHZF2UDaQjg5AdkAdGl+dwpJLQTb6MBENUR8hYntV7wTBg8qLADE6LpV1BkMQwAeN50gw
	 bk5LmK7ZcY28UEq2hzQUakjnuyOrEbPxBZgXyk2StTszel85XtgPsZQh0Bxul9koKyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841876;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1No/mA5UTDeA0hvJQr5iDeRm2DQdzOnZvvK9KDOYKSY=;
	b=dfq8qf+guXO7O03P9UduKIsFKaOSlPGvPiRMpUuuf2pjNmUYpzo7/gx68JgPokYqxKrs
	 GQfkS1tyn37ug1J+Dk0mMctYKOgfOQpDQfXfxWePzUWoa+6eQXgMXh4/GC4FC8EpqEuTy
	 M1ZyfZwVnJgZkRPnbNoBa47+Hz1B4+KsNdzcTfIxGzajCa1MAQByeq1xl65GrlMiiFYc6
	 1WyP9ISQAwlw/ccywlrY7pbyqeuT1WxC2XXitmMqA9KQGHvPcz651yTx0OwPrarTKfKQ4
	 JuclMSadOuH7Ea15d6DYOVWrzQ7LPj3F0cptw3vQZGWUx6CrDTbPP8HhZTNlwDSSzLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlrC+qeA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3974160A2602;
	Wed,  9 Dec 2026 18:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlrC+qeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1CB81F00A04;
	Wed,  9 Dec 2026 18:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841875;
	bh=1No/mA5UTDeA0hvJQr5iDeRm2DQdzOnZvvK9KDOYKSY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UlrC+qeAjMDlV9vIIwA7sB3Jk2Er1W2slhBraV4thjmldcP1xr/ZPLmM89MLgwwq1
	 qujRx8tDNIF/TCvA9XAlESKLuOSh6QGMZ+2u6ur2O0iIaMsME1x6uoGLl+LSzbFi8A
	 pPjcnqKsp9ZkC5dl1NV9PVgiK6CDDWFsdvgylAMwRBpMiRXEsBNTV7Qejv65kKt5xz
	 SSrxr9vjVUGdAiY5ft/qiKq5xn198IBxRV0C2OENuEC0JySBGBkkbYlxwpm/vlJZAU
	 pVWSnbXFNpQR73SkYt8MUDNCS270t2W5ehUOx/GAmKw730gXiCoA50eOjpIECmXRax
	 gvfAS9mM13RxQ==
Subject:
 Re: [PATCH net-next v5] selftests: net: add tests for the QRTR socket family
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: mani@kernel.org, shuah@kernel.org, hangbin.liu@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 18:44:34 +0000
Message-ID: <179684187452.3148.12429880689347798825@kernel.org>
In-Reply-To: <20261207034410.311191-1-muralikrishna2444b@gmail.com>
References: <20261207034410.311191-1-muralikrishna2444b@gmail.com>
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

- [Medium] On Qualcomm boards with an IPA modem, the new qrtr_endpoint
  selftest resets the IPA driver's modem QMI state on every run,…
- [Low] The comment on bind_unprivileged_port in
  tools/testing/selftests/net/qrtr/qrtr_sock.c states a rule that is…

--

selftests: net: add tests for the QRTR socket family

This adds kselftests for net/qrtr. qrtr_sock checks the AF_QIPCRTR bind,
port assignment and local delivery rules. qrtr_endpoint writes crafted
frames to /dev/qrtr-tun to exercise the validation in qrtr_endpoint_post().
A qrtr.sh wrapper loads the modules and runs both programs, and the patch
adds net/qrtr to the default selftest TARGETS.

Link: https://lore.kernel.org/r/20261203122145.144381-1-muralikrishna2444b@gmail.com [v4]
Link: https://lore.kernel.org/r/20261202120303.257866-1-muralikrishna2444b@gmail.com [v3]
Link: https://lore.kernel.org/r/20261201104515.45339-1-muralikrishna2444b@gmail.com [v2]
Link: https://lore.kernel.org/r/20261124150753.115914-1-muralikrishna2444b@gmail.com [v1]

> diff --git a/tools/testing/selftests/net/qrtr/qrtr_endpoint.c b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
> new file mode 100644
> index 0000000000000..332910bb402f3
> --- /dev/null
> +++ b/tools/testing/selftests/net/qrtr/qrtr_endpoint.c
> @@ -0,0 +1,424 @@

[ ... ]

> +/*
> + * The node id the test endpoint claims. Accepted frames make the kernel assign
> + * it to the qrtr-tun endpoint, even if another node already has it, so it must
> + * not be the id of a real remote processor on a Qualcomm board. Those ids come
> + * from firmware and are small; use one near the top of the 16-bit node fields
> + * of a version 2 header instead.
> + */
> +#define TEST_SRC_NODE		0xfff0

[Severity: Medium]
Does using 0xfff0 keep the suite from disturbing a Qualcomm board that has
an IPA modem? The commit message says:

  The test endpoint claims node id 0xfff0, well clear of the small ids
  Qualcomm firmware gives its remote processors, so that running the suite
  on a Qualcomm board does not impersonate one of them.

Five tests write a frame that qrtr_endpoint_post() accepts: valid_hello,
data_to_normal_port, resume_tx_to_normal_port, legacy_control_port and
valid_v2_hello. Each of them reaches qrtr_node_assign(node, cb->src_node),
which registers node 0xfff0 for the qrtr-tun endpoint.

FIXTURE_TEARDOWN(tun) then closes the fd, and that sends a BYE from node
0xfff0 to the local name server:

qrtr_tun_release()
  qrtr_endpoint_unregister()
    pkt->cmd = cpu_to_le32(QRTR_TYPE_BYE);
    qrtr_local_enqueue(NULL, skb, QRTR_TYPE_BYE, &src, &dst);

In ctrl_cmd_bye(), node_get() allocates node 0xfff0 if the name server has
not seen it yet. The function therefore does not return early, and it
forwards the BYE to every local server:

net/qrtr/ns.c:ctrl_cmd_bye() {
    ...
	pkt.client.node = cpu_to_le32(from->sq_node);

	xa_for_each(&local_node->servers, index, srv) {
    ...
}

IPA's QMI server is one of those servers, and ipa_server_bye() ignores its
node argument:

drivers/net/ipa/ipa_qmi.c:ipa_server_bye() {
    ...
	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
    ...
	ipa_qmi->modem_ready = false;
	ipa_qmi->indication_requested = false;
	ipa_qmi->indication_sent = false;
}

Won't this clear the IPA driver's modem handshake state on every run, even
though the modem is still up?

The test could also run during the initial handshake, after
ipa_client_new_server() sets modem_sq but before init_driver_work sends
INIT_DRIVER. Could modem bring-up fail in that case?

The patch also adds net/qrtr to the default TARGETS in
tools/testing/selftests/Makefile, and qrtr.sh modprobes qrtr-tun. So a
normal root kselftest run on such a board would take this path.

The notes below the --- line say the ipa_server_bye() behaviour looks like
a bug in ipa_qmi.c, but those notes won't reach git history. Should the
commit message and the comment above TEST_SRC_NODE say this? Or should the
fixture or qrtr.sh avoid the accepted-frame tests when IPA is present?

> diff --git a/tools/testing/selftests/net/qrtr/qrtr_sock.c b/tools/testing/selftests/net/qrtr/qrtr_sock.c
> new file mode 100644
> index 0000000000000..307b76d21f4a0
> --- /dev/null
> +++ b/tools/testing/selftests/net/qrtr/qrtr_sock.c
> @@ -0,0 +1,425 @@

[ ... ]

> +/*
> + * A port at or above the ephemeral range may be claimed by any user, so the
> + * bind must succeed even with CAP_NET_ADMIN dropped. The first port of the
> + * range is checked too, since qrtr_port_assign() makes it unprivileged
> + * although the comment above it says ">": another socket on the system may
> + * already hold it, but the bind must not be refused for lack of privilege.
> + */
> +TEST_F(qrtr, bind_unprivileged_port)

[Severity: Low]
This isn't a bug, but does this rule hold for the whole port space?
sq_port is a __u32, but __qrtr_bind() stores it in a signed int:

net/qrtr/af_qrtr.c:__qrtr_bind() {
	int port;
    ...
	port = addr->sq_port;
	rc = qrtr_port_assign(ipc, &port);
    ...
}

qrtr_port_assign() then compares it as a signed value:

	} else if (*port < QRTR_MIN_EPH_SOCKET && !capable(CAP_NET_ADMIN)) {
		rc = -EACCES;

Every sq_port from 0x80000000 to 0xffffffff, QRTR_PORT_CTRL included, is
negative there and needs CAP_NET_ADMIN. The test's assertions only use
ports up to QRTR_MAX_EPH_SOCKET, so they are correct. Only the comment
states the rule too broadly.

Could the comment say the rule covers ports up to 0x7fffffff?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207034410.311191-1-muralikrishna2444b%40gmail.com
