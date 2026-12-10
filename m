Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929159;
	b=NYlFyGsym6DxOkLrw/BpcuOALix+d/QHgkE9n1Zbgli3bFRyn/bl+XTpTiuxVhTTzk1r
	 ywbD7VhX+WLRlm8/Ujy/FzDsR/kgNe22cDRCZ98blCALE2pRsYJki8/FHe6LtAA4v/k56
	 SE7ztuLG2JenNp0B4zEf1vVBnNzGSrKefr//spzsLRZbtxjFgFhpwNPhLwyyov7e++yga
	 JyRXDlyXQ9OMaQvaFh+PU3kIraYURX7XwDZXPXIRZgFkIYLJBrpHEoREQef1TUQHNOYgS
	 tIQM7aE0fg6Jg9v59rvpD5STu27y0oN/+HOamzGWnEg5pT+ng5kH+tdovE0S/XeqSCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929159;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=T7za3w7pdRemGv7VWH6XyQRlRMWSUX+aFoDi5cCTjVk=;
	b=IMGieFmt5Sbq79f44A9KPUszE3ZkzSmCdZ8mQXeKUAo/EEXtqKbpXlSafhEAshxK/32g
	 2IHvTEBLbizeUjFU8gpgro5toW/9YAMQyG/+/42D4hc9k8AFTzplYmUxwEM+TuXKyLK1H
	 6H4URvFr7xc03AYwkqC2IcYX8J0H2Z/lIfHYeLiU6Zvg881lNmODI4QkvUf/9xtzf5osm
	 zMIP+u0grfOU1lDUHSlWQX9s1rUknAedgG3ZGNKA1VWtAWkA7lAgi1IPWgtuf0tc+zsBA
	 FiapmBy06Rgnfk87tqCcveLx3Inf9MBPsFCZQdBh1Wsw2UHezigPAx7hfIV6lMm8bvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjS6sDOh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89CE606A681;
	Thu, 10 Dec 2026 18:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjS6sDOh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E281F00A06;
	Thu, 10 Dec 2026 18:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929159;
	bh=T7za3w7pdRemGv7VWH6XyQRlRMWSUX+aFoDi5cCTjVk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VjS6sDOhWYdn9nMHFxQNG4UdrrfXFGv36vVvj+zGBNCfb17vjPFbhKIe9tT3OtKNy
	 FN1zRePw0ZRjuPDVjtSgKHEqEZ53AsbLBPoE7Z9XmIWTcPn9HfmEMNQ1+WgHo6cxyc
	 32Ndf4R9Un+61EhpMvIs1kkgxszGR8tFtXhrAdNApJcY4tAGrFjmQzmFF0FJoodyFe
	 cjKzxD5Ce/G8Vi/5js95w5ubspNx88ABNnNsiHPmpH32Vt3Fbqe39aX/0gesYmDUbB
	 Y3we5j2Ajd+S0YU+BSqGyXepxVI55rGstVGEmRds5R7xLIasvx4/adULrJiJh/b11Q
	 CUmxLtUaIveHQ==
Subject:
 Re: [PATCH net-next v3 3/4] selftests: drv-net: add a kperf stream test
From: netdev-bot+sashiko@kernel.org
To: sdf.kernel@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me,
 maciej.fijalkowski@intel.com, willemb@google.com,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 10 Dec 2026 18:59:18 +0000
Message-ID: <179692915830.3148.12972002411017306105@kernel.org>
In-Reply-To: <20261209172046.715934-4-sdf.kernel@gmail.com>
References: <20261209172046.715934-4-sdf.kernel@gmail.com>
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

- [Medium] The "zerocopy" variant of tcp() in
  tools/testing/selftests/drivers/net/perf/stream.py passes "--zerocopy-…
- [Low] The commit message says stream.py runs "with the same settings as
  devmem.py otherwise" (other than the single connection).

--

selftests: drv-net: add a kperf stream test

This adds stream.py, which uses kperf to measure the throughput of one TCP
connection. It has a copy variant and a zerocopy variant, which uses
MSG_ZEROCOPY on the sender and TCP_ZEROCOPY_RECEIVE on the receiver. kperf
pins the application a few CPUs away from the flow's interrupts.

> diff --git a/tools/testing/selftests/drivers/net/perf/stream.py b/tools/testing/selftests/drivers/net/perf/stream.py
> new file mode 100755
> index 0000000000000..14afb2667fcc8
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/perf/stream.py
> @@ -0,0 +1,40 @@

[ ... ]

> +@ksft_variants([
> +    KsftNamedVariant("copy", []),
> +    KsftNamedVariant("zerocopy", ["--msg-zerocopy", "--zerocopy-rx"]),

[Severity: Medium]
On a default NIC configuration, does the zerocopy variant actually
exercise the TCP_ZEROCOPY_RECEIVE mapping path?

The receive side maps a fragment only if it is exactly one page and
page aligned:

net/ipv4/tcp.c:can_map_frag() {
	...
	if (skb_frag_size(frag) != PAGE_SIZE || skb_frag_off(frag))
		return false;
	...
}

tcp() does not enable tcp-data-split, set hds-thresh, enable rx-gro-hw or
raise the MTU. NetDrvEpEnv does none of this either.

On a 1500 byte MTU link without header-data split, the payload fragments
are roughly MSS sized. can_map_frag() would reject every one of them, so
all the data would go through the copy fallback.

devmem.py in the same directory sets this up before it runs kperf:

tools/testing/selftests/drivers/net/perf/devmem.py:kperf() {
    _enable_hw_gro(cfg)
    ...
        "tcp-data-split": "enabled",
    ...
        config["hds-thresh"] = 0
    ...
}

Nothing checks whether any data was mapped, either. The only output is:

    ksft_metric("throughput", result.target_throughput, goal="higher")

and ksft_metric() does not affect the test result.

kperf could handle this in one of two ways:

  - It silently copies when nothing maps. Then tcp.zerocopy reports copy
    receive throughput. A regression that stopped mapping entirely, such
    as a stricter can_map_frag(), would go unnoticed.
  - It treats "nothing mapped" as an error. Then the variant fails on
    default setups.

Should the test set up header-data split and HW-GRO the way devmem.py
does? Or should it at least check that zero-copy receive happened?

The later "selftests: drv-net: remove the iperf performance test" patch
in this series leaves stream.py unchanged, so this issue remains at the
end of the series.

> +])
> +def tcp(cfg, mode_args) -> None:
> +    """Measure the throughput of one TCP connection."""
> +    stream_args = [
> +        "--time", "15",
> +        "--num-connections", "1",
> +        "--read-size", str(64 << 20),
> +        "--write-size", str(64 << 20),
> +        "--pin-off", "4",
> +        "--validate", "no",
> +        *mode_args,
> +    ]

[Severity: Low]
The commit message says:

    Add stream.py, which measures the throughput of one TCP connection with
    kperf, with the same settings as devmem.py otherwise

Is that accurate? devmem.py's kperf() also does the following, and
tcp() here does none of it:

  - enables rx-gro-hw via _enable_hw_gro()
  - sets tcp-data-split=enabled and hds-thresh=0 via ethnl.rings_set()
  - passes "--num-rx-queues", "4" to kperf, which reprograms the RSS table

The two tests therefore run with different NIC configurations, and their
numbers can't be compared directly.

The commit message also says:

    One connection is bound by the CPU rather than the line rate

The test does not enforce or check this. On a 10G or 25G link, couldn't
one pinned stream saturate the link? The metric would then follow the
line rate rather than the cost of the stack and the driver.

Could the commit message be reworded to match what the test does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209172046.715934-1-sdf.kernel%40gmail.com
