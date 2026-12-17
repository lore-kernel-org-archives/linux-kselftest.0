Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468513;
	b=V8G/eUd6iWVbUiSEx4hVa2jHRIcSeGWJ5mXYHgIyjYDfFOOUasAoIg1429ZvcQNomBiV
	 /yiUbgiRH3gHpUsCa9jHUnQyQGIJk1P14r3XBAWrOlFQ746jO8Yw2iR3FELnt/yNxpq12
	 xigxFq5oOd8DeB2wGRFm+3UqdYmwKjQOnVp66b7DO8yt69W5ZOgUpWo6qqfSMcRDi/ira
	 qjR/QIs+KIngNleI8hhw0Jfj9mrgMxbQ9fdi6SrFm94dQP5JN/H05n9vCExOiWi6jOwFS
	 39dmDYKD1wETzY67xCn2mJAj+fMNmHAzHDnw2lvNWa3arESxC7PYaO0tqnMABCHoKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
	b=IRiOZUcFHGAqm++Gxled69E2wK2pBS8aJSUrrb+kS53sAGS3kpg+8pVz1C4e7yAcj1qE
	 M7iGtM9W5BzVS49AX7i87eZ3+ZUpMOzhK0FTpTwRkecuAycm/TUtimyrJXfZMku4S7vp3
	 he3ifDnBMcCZZo8PxGWvW+uIIrLrYl3hH3BhSDAJk/OIyjmcfy8vjb7Z6hkeRoDaoWJZP
	 LM3TSCiiVmyj445VAjN/yyyz1QliUGoilz77KOtykNrHZ1l6heUvEinWjMqWxdLT5UIhO
	 Yz9ybTk/PfbEEn9Hgx7+z6TXMWflV71wuDIpKxtHvZI/WjL6KxhfBzqHWc4djdxAhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CIQjVGpK;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575C8606A321
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 00:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CIQjVGpK
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602a8d7ca4so4728151cf.3
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 16:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468511; x=1798073311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
        b=CIQjVGpKLcjz5DrIVGFIfHE9kYP3u38WaWVILajlex3xQriVnjdoUCiNOmClfK+pL7
         eDdOPJv4VQEr2oXLIPRYXXQuVmWyyTNOEdX5fjIXVgqN1OtheQvSgeUNT0tZEu69pNhQ
         6knlgx/Pq3gq3GtaAVz4mZ98xX37dlRV4/REPhyvD85nIusl7HJ+WUroq8353/4r+gVa
         /5ivNEprvdM4skKadUq/qDCWTFEr1BWkyu7Nxtkg37VCwiA3SsZjy7SyFV/CKpDgD0W+
         nzZRGZi4iMfzBEyVq2gbhlyikrapWyAPCnOMDc5zYKu2CYLhz0bax6CHOcTXekxFUVfU
         ZjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468511; x=1798073311;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
        b=d1MdJ2ani+dNoApV71xdXzYGUWMZYHYMIXW/P9bENbXcGouVfe7MnhwSWjZLhe4aOy
         zOq/1CKUdPgzk10xu5Tj7LN9nwCcH6XH80rQV/z+ycKQ4irkxC1XILLCNLXbmh+LOx9R
         iffR9V1M33k3H24qhcJ6PeG1NJvJ/juwlKF2O1rRHorqnB61INirabHHTLUSIshzcWBD
         86x6Os46MhWXkK28jPFcOxURiveTYax97EMXVRy74GoNg9+Up5ycCswuhNqOkeObYnms
         tmlVQZ1setbQpuWCx8BAUv8w0wqRjca0/4l9bQuDigZpfuQNSNDXcN0n5XClFAdm27S5
         SvmA==
X-Forwarded-Encrypted: i=1; AL+hErG0QsUvgc4zfDlQtNHEKhcJCBeJ26yk9WrJg69c2PrGOvfBcgLLO7/nUcF+gwMfaSQDqKEPxNlpNDgyZ+/pXv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpEFumyj9ypH9zsH6nENhE0rmPBjJF7ICgQ3azN84DdH9/kpdc
	4dIZ5VjWsvMdnXXOZ8oO6Y72NmwkiYQ1AuNc+oSjak/9Zy8n2mCSaItfEzgpPFG74cS9bB55Lhh
	1NQvxCbtF5Q==
X-Received: from qvcu15.prod.google.com ([2002:a05:6214:1c0f:b0:91e:a381:33f5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:7a8c:b0:533:2c5b:d668
 with SMTP id d75a77b69052e-5603fe272f6mr55130091cf.30.1797468511024; Wed, 16
 Dec 2026 16:48:31 -0800 (PST)
Date: Wed, 16 Dec 2026 19:48:30 -0500
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
Message-ID: <willemb.1e0237b31d9e9@google.com>
Subject: Re: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and
 add RR
From: Willem de Bruijn <willemb@google.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org, 
	shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me, 
	maciej.fijalkowski@intel.com, willemb@google.com, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Stanislav Fomichev wrote:
> From: Stanislav Fomichev <sdf@fomichev.me>
>=20
> Recently added iperf throughput runs (918696-924166) have not been stable=
:
>=20
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508=
305201279}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816=
851430006}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795=
621872379}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863=
365714747}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.3815=
7195808748}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137=
239021106}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.7357=
8035463773}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304=
223077422}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.7953=
6587818043}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843=
017237692}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885=
187718259}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323=
033205535}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284=
599832805}
>=20
> Compared to kperf devmem:
>=20
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}
>=20
> This is most likely due to --pin-off we are doing with kperf. So replace
> iperf with kperf (add regular and zerocopy variants).
>=20
> At the same time, add closed loop RR stats to estimate the amount PPS
> we can take (so I can follow up with open loop RR).
>=20
> v3:
> - rebase on net-next, pass sw_test rather than nsim_test to
>   NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
>   ("selftests: drv-net: rename nsim_test to sw_test") renamed it
>   (Willem)
> - add Bj=C3=B6rn's Reviewed-by
>=20
> v2:
> - fix the ruff UP045 warnings (Willem)
> - send with matching From and Signed-off-by addresses (Willem)
> - say that the first value kperf reports for each metric is kept, rather
>   than the values of the first flow (Sashiko)
>=20
> Stanislav Fomichev (4):
>   selftests: drv-net: kperf: support request-response tests
>   selftests: drv-net: add a closed-loop request-response test
>   selftests: drv-net: add a kperf stream test
>   selftests: drv-net: remove the iperf performance test
>=20
>  .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
>  .../selftests/drivers/net/perf/Makefile       |  3 +-
>  .../selftests/drivers/net/perf/iperf.py       | 23 ---------
>  .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
>  .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
>  5 files changed, 120 insertions(+), 26 deletions(-)
>  delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
>  create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
>  create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py
>=20
> --=20
> 2.53.1-Meta
>=20

How serious are the Sashiko Medium findings. Fix in v4, fix separately,
or safe to ignore? In particular zerocopy test while falling back onto
copy when prereqs are not met.

1. Patch 2/4 (rr.py): _report() passes optional KperfResult RR fields
(defaulting to None) directly to ksft_metric(), so a parse miss silently
passes with eight null metrics and no kperf log dump. Please validate the
expected RR metrics before calling ksft_metric().

2. Patch 3/4 (stream.py): tcp.zerocopy passes --zerocopy-rx without
configuring the can_map_frag() prerequisites (tcp-data-split,
hds-thresh=3D0, rx-gro-hw/MTU) or checking mapped pages, and ran slower
than copy in v2 NIPA. Please either configure/verify those prerequisites
(skipping when unsupported) or drop the zerocopy variant until the
follow-up setup/kernel fix is ready.
