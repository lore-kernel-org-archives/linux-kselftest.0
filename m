Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259162;
	b=x6yaHJ/CGHubRXROAuQKXXCVXGebJE+ac4Km1kIvygqzBSTC50KUm7lY2oAKrE1ZRsdy
	 gJ2qMLaeauyeYAWVJeg2wOTXhcoqxhmZZAHd3imU05vKA/vxttVFSlc12zNuZv1UGP4mf
	 jl8ID7rXu2R+Qp4n6mhqdiafQuNOPWfS0sdrxK1cE+y9EzRSl2Rjnmre83yvFw1TjmNIT
	 LjGSbCaoVxHPKtzyP99SS5CfJ8sOOKKlteFE6/KT07hs0sz935jS7VjR30CDxDCNNwuJl
	 oBPa31aH5LZdpJ85yLphxTe2fs5CYJJ7RoyY1P+ICnWOYjCWhH4XXToH3aja0ovWg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259162;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oBH5K+BuN8DV9tx9LZuVfe6s7Ozfr2i1eOFB2bfVEak=;
	b=IhwVxCgkgNgN1cJ0PckxsrzRmzn7d0Xcx9NMXVqyyK/J/uusoMDs7a/kcEH9ZJcodD+a
	 RVcdRmus3p3j8KIg7+6KIz6ArShWVIKLtVZbf9a8crriFqZfXpons+ouMCpjIlplolnnI
	 tdQogrb+QmlWazJuA27psdvQM32o0h6qo7CnTllZulrt/ODGMZGTkf4IvnBUUokRGt8q/
	 75+oAlU2glemvXL4/pVGKWT/MGxv3KfPeHYj6WechOaFCYcbIODtEqID8/a1BUs1nQs/I
	 UmSUgsIsYYDB7oyiH0tz1kpjdsRkm+OEV7UwC/G1kavHWfDj2iNcEWlFLZhwG4ECbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zb4RLQvo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9503606BB70;
	Mon, 14 Dec 2026 14:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zb4RLQvo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E43B1F01566;
	Mon, 14 Dec 2026 14:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259162;
	bh=oBH5K+BuN8DV9tx9LZuVfe6s7Ozfr2i1eOFB2bfVEak=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zb4RLQvoMYxFCaWHlMLNDZhZcK8uWNM16hsbjGYmjnUoRI8rWuZSGZHfZ3t6SbXnY
	 WujcmeJXaWvcql4ccSHwoaEQdGXf1yD8NR4OkHV8IuIE3Gg8JCF0SWCfdeWAEUJopl
	 6TQoNhJ/RwHFd5MtwOdJ4a/9TkkfN6zWtEmTvetuVw9um27nnmH0YkR+XhHjw8lxlw
	 BkEhVuqEwacQQ1+nHiF+7Nw7M6hxwgKaFzS8PEbGvzsbl0geA+wGpeOUG3TH1asOt/
	 sdwysC5AwwcA/CGc0WE9J+qUODFUTHMbj87n/sxwaQCZLU3KxVkQnLJIWEBjSgNacE
	 SzoGb3eiOWp8w==
Subject:
 Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
From: netdev-bot+sashiko@kernel.org
To: muralikrishna2444b@gmail.com
Cc: mani@kernel.org, shuah@kernel.org, hangbin.liu@linux.dev,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 14:39:21 +0000
Message-ID: <179725916162.3136.2291633406072185535@kernel.org>
In-Reply-To: <20261210114029.32352-1-muralikrishna2444b@gmail.com>
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com>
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

- [Medium] Running the new qrtr_endpoint selftest on a board with an IPA
  modem resets IPA's record of the modem's QMI state, and the patch puts…

--

selftests: net: add tests for the QRTR socket family

This adds tools/testing/selftests/net/qrtr with two programs. qrtr_sock
covers the AF_QIPCRTR socket contract. qrtr_endpoint writes crafted frames
to /dev/qrtr-tun to exercise frame validation in qrtr_endpoint_post(). A
qrtr.sh wrapper loads the modules and runs both programs, and net/qrtr is
added to the default kselftest TARGETS.

Link: https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com [1]

> diff --git a/tools/testing/selftests/Makefile b/tools/testing/selftests/Makefile
> index c55d7792b27c4..3d0916b60f450 100644
> --- a/tools/testing/selftests/Makefile
> +++ b/tools/testing/selftests/Makefile
> @@ -97,6 +97,7 @@ TARGETS += net/openvswitch
>  TARGETS += net/ovpn
>  TARGETS += net/packetdrill
>  TARGETS += net/ppp
> +TARGETS += net/qrtr

[Severity: Medium]
With net/qrtr in the default TARGETS, a plain kselftest run also runs
qrtr_endpoint. On a board with an IPA modem, could that reset IPA's modem
QMI state while the modem is still running?

Five tests get a frame accepted: valid_hello, legacy_control_port,
valid_v2_hello, data_to_normal_port and resume_tx_to_normal_port. For each
of them, qrtr_endpoint_post() calls qrtr_node_assign() for node 0xfff0.

FIXTURE_TEARDOWN(tun) then closes /dev/qrtr-tun, and the BYE goes out like
this:

qrtr_endpoint_unregister()
  qrtr_local_enqueue(NULL, skb, QRTR_TYPE_BYE, &src, &dst)
    (src.sq_node = 0xfff0, delivered to the name server)
ctrl_cmd_bye() in net/qrtr/ns.c
  forwards a BYE with client.node = 0xfff0 to every local server
qmi_recv_bye()
  ops->bye() -> ipa_server_bye()

ipa_server_bye() in drivers/net/ipa/ipa_qmi.c never checks node:

static void ipa_server_bye(struct qmi_handle *qmi, unsigned int node)
{
	...
	memset(&ipa_qmi->modem_sq, 0, sizeof(ipa_qmi->modem_sq));
	...
	ipa_qmi->modem_ready = false;
	ipa_qmi->indication_requested = false;
	ipa_qmi->indication_sent = false;
}

The modem does not repeat the handshake by itself, so this state stays
wrong until the modem really restarts.

If the run overlaps the boot handshake, after INIT_DRIVER succeeded but
before DRIVER_INIT_COMPLETE, clearing modem_ready makes ipa_qmi_ready()
return early. Wouldn't ipa_modem_start() then never be called?

The commit message describes this case: "A fix for ipa_qmi.c has been
posted [1]. Until it is applied, running qrtr_endpoint on such a board
resets that state." That fix is not in this tree, and this patch does not
depend on it. There is no series ordering and no opt-in. There is also no
skip guard, such as skipping when a real remote QRTR node or an IPA QMI
service is present.

Could this patch be ordered after the ipa_qmi.c fix? If not, could
qrtr_endpoint stay out of default runs until the fix is merged?

For comparison, qmi_bye_cb() in sound/usb/qcom/qc_audio_offload.c is the
only other in-tree .bye handler, and it does check the node.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210114029.32352-1-muralikrishna2444b%40gmail.com
