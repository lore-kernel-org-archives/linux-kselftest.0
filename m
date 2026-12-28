Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465507;
	b=AOVW3WNwXu/iZQXahkyRiVMuJ9EufmALE+wp3/tDoCUPcqC2rUJLMqOfW6aVOCPaQfoU
	 SO7tageF6pmDzXe5vrL8TARSb+wT3q/M4ndR1l7xsDe+uIcVkIYtnCrLJD5uQ3Hooemsk
	 a3KKDobq79Rxam2Tt+R+C/iK1HUE8MMejiNYIbMaybK8S029cB2+ybpo+Ps5lO2V1e6b8
	 XD5tc6a6iW7IDyK0q2ihD0PjeRr/2tptGoTa1HGAZbFy+x+m4eH9v6tHDL4Gg+JK5LUqP
	 HGSDalnsCwJts6I7Dxb8PbX9em9YGyinT/KOihFYqdvEnKW0cm8HPKmxBM4e7UWdVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465507;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mKIRhm6NV6odBoWRJEoiAQjuUe9f2uhjuEKT077bxh8=;
	b=N8IAP6eWGqUo5YTcDdfQFazMixiq9QtYkICBnJ/or+CPLpqzK8eMutEs1mQw/M7h4HoQ
	 NrPi8/8Xy7EmXV5hOOnZGmGx6H2DX8I86czHBiZUrynOb+BEu233x+LqYVEB7qI1bkvxf
	 QtRo4PyCBmoFfjWD3ESEhhbcjY0wimfme03guLXslTg4GkKZ2YRpMPb5y7iJsSw9S9KAI
	 pduFFa/tDkTu1GBlQYhmWNEE3ct7SyI9NgXhFzepZqI9N3zg44aHrZDioavY2rPaKEBLk
	 HUTaeUSx2EqQYn9gUuzd5CdFLfOK0SJxmz/wHmpNq7W0c/9GA5CADbzxkck2qCCgS0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah1dNhOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B151606A690;
	Mon, 28 Dec 2026 13:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah1dNhOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39F381F000D9;
	Mon, 28 Dec 2026 13:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798465507;
	bh=mKIRhm6NV6odBoWRJEoiAQjuUe9f2uhjuEKT077bxh8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ah1dNhOWEZyU1a9bKVHEmdJL4uyI1jAJCpjBatsvQMtCu2dbzRxFx3XbgJ0dfqIrA
	 NS+R/QBKgPyGIfSde7ye7MX+tM5DMMRA1qlk6gXTl2KEivOZ9stJ6baM4hGLf7GOhf
	 VGu31vrXeCm43SQ4ByodiLhpQ+ngnZUKRPXW1wMNZl29zb84Ov5VLZG6MpUC1dtgUU
	 SuQy2Jwob6YQA+GZtQO+wTNmQYmVtFP//nvP9xIdR+AUQsO75rp7AV7FX1+LtSEDd4
	 wvHYmMRzKFVg7LrW2TbZVsQbWK2fJqJyicngoh0ez2DBGrBQdE34up7dYL4oI5k+4Y
	 8w9gex1iAXUpg==
Subject: Re: [PATCH net v2 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
From: netdev-bot+sashiko@kernel.org
To: pikaball@foxmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, victor@mojatatu.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jeremy.Jean@oss.cyber.gouv.fr
Date: Mon, 28 Dec 2026 13:45:05 +0000
Message-ID: <179846550579.179043.14912776638362747341@kernel.org>
In-Reply-To: <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
References: <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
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

- [Medium] tdc cases 7e31 and 7e32 in tools/testing/selftests/tc-
  testing/tc-tests/qdiscs/qfq.json never verify the precondition for the…
- [Low] tdc cases 7e31 and 7e32 in tools/testing/selftests/tc-testing/tc-
  tests/qdiscs/qfq.json cover only one of the two reentrancy checks in…

--

selftests: tc-testing: add qfq reentrant qlen_notify tests

This commit adds two tdc regression tests, 7e31 and 7e32, to qfq.json. They
cover a synchronous reentrant qfq_qlen_notify() triggered when a child qdisc
drops its last packet during qfq_peek_skb(), with one and with multiple
remaining active aggregates.

> diff --git a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
> index c956439298414..ecc34fef84d13 100644
> --- a/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
> +++ b/tools/testing/selftests/tc-testing/tc-tests/qdiscs/qfq.json
> @@ -276,5 +276,77 @@

[ ... ]

> +    {
> +        "id": "7e31",
> +        "name": "QFQ dequeue handles reentrant qlen_notify with one remaining aggregate",

[ ... ]

> +            "$TC qdisc add dev $DUMMY parent 1:1 handle 10: netem delay 200ms",
> +            "$TC qdisc add dev $DUMMY parent 10:1 handle 11: pfifo limit 0",
> +            "$TC qdisc add dev $DUMMY parent 1:2 handle 20: netem delay 10000ms",
> +            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.1/32 classid 1:1",
> +            "$TC filter add dev $DUMMY parent 1: protocol ip flower dst_ip 10.10.11.2/32 classid 1:2",
> +            "ping -c 1 -W 1 10.10.11.2 -I $DUMMY > /dev/null 2>&1 || true",

[Severity: Medium]
Can test 7e31 in qfq.json pass without exercising the bug if this ping never
leaves a packet queued in class 1:2?

The scenario needs 1:2 to still be backlogged when 1:1 drops its last packet.
qfq_enqueue() only makes a class active after a successful enqueue, so
configuring 1:2 and its netem is not enough on its own.

If the 1:2 packet was never queued, or left its 10000ms netem before the 1:1
drop, an unpatched qfq_dequeue() takes the existing safe exit:

net/sched/sch_qfq.c:qfq_dequeue() {
    ...
		} else if (sch->q.qlen == 0) { /* no aggregate to serve */
			q->in_serv_agg = NULL;
			return NULL;
		}
    ...
}

Nothing in the test or in tdc.py appears to notice this:

- The ping ends in || true, so prepare_env() always sees exit status 0.

- The match pattern only checks the drop counter of pfifo 11:, which depends
  only on the 10.10.11.1 ping.

- The command under test, qdisc del parent 1:2, succeeds whether or not
  netem 20: held a packet, and it removes the qdisc whose backlog would have
  shown the precondition.

Test 7e32 has the same gap for the pings to 10.10.11.2 and 10.10.11.3. If one
of those two packets is missing, wouldn't it silently become the
single-aggregate case?

Could the tests check for a nonzero backlog on netem 20: (and on netem 30: in
7e32) before the drop is triggered?

> +            "ping -c 1 -W 1 10.10.11.1 -I $DUMMY > /dev/null 2>&1 || true"
> +        ],
> +        "cmdUnderTest": "$TC qdisc del dev $DUMMY parent 1:2",
> +        "expExitCode": "0",
> +        "verifyCmd": "$TC -s qdisc show dev $DUMMY",
> +        "matchPattern": "qdisc pfifo 11: parent 10:1 limit 0p\\s+Sent 0 bytes 0 pkt \\(dropped 1,",

[Severity: Low]
This isn't a bug, but do 7e31 and 7e32 cover only the first of the two
reentrancy checks in qfq_dequeue()?

With the 200ms delay on netem 10:, and assuming the dequeue triggered by the
1:1 enqueue runs before that delay expires, 1:1 is already the in-service
aggregate when the pfifo drops its packet. The drop then happens in the first
qfq_peek_skb() call:

net/sched/sch_qfq.c:qfq_dequeue() {
    ...
		skb = qfq_peek_skb(in_serv_agg, &cl, &len);
		if (q->in_serv_agg != in_serv_agg || !cl_is_active(cl))
			goto retry;
    ...
}

The same check after qfq_choose_next_agg() and the second qfq_peek_skb() call
never sees a reentrant qlen_notify in either test.

The tests also don't check that a remaining aggregate is served after the
retry. Every peer packet sits behind a 10000ms netem, so none can be sent at
the time of the drop, and the match pattern only looks at the drop counter of
pfifo 11:.

Would both tests still pass if the second goto retry were removed, or if the
first one were replaced by return NULL?

Could a variant be added where a peer packet is ready when the drop happens,
verified through the peer's Sent counter?

> +        "matchCount": "1",

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A%40qq.com
