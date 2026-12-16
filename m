Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447664;
	b=o+pr9EKeiZCxg0ie3ePSQ7Gq7BnpfI+x3GDVi11hNUeLZ9bkUmc8hkdsa2CzOWtrCfNp
	 XxzPmxZ1mn1iulmJGfDRzOSQuYXS/GXRHWUNrqtYB1oY1QiUiiEEW5CophCYO8C/vf/Pc
	 ERFupocNyDIRvXZT+zm6NNdYifgweS2rNhz6xM0NgFrl36s1e2yy7/v9d3/6eX2D3UnGS
	 piRakCY+L9YHipEeLwFP1NIuZ2rovLmbxILMIIWFIFOMHlJZkzXTklw9/dXsovhZGvmK1
	 lcLPEBkssBmWw1M4HFajd22qkdJ437WCHEqu7tX1CIkl0uj/6UVr7axXzhkYFABkWZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447664;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zq7BZQYmfjo2bfh6C559Fy6iUh7TbOQkDYh52QJWp9A=;
	b=oSpz1G/w1Pm00PZotbKvgc0g77wx6iX319AQ28DeZphAy/0luhF1Bzwv9DRHQCWiaZDo
	 qEoXozqK79j4SzqV2eqiJf+vUtxCeDMT7gZnzQ9MFmtuofBXHs/i4XP6Q23y1neQ2+oNo
	 Zz1sYgBXuGg8ERTz3h+lY+8rpoa64N/Lo6EN1O+Co+UKM6jwuZ6HzfAFBxofNgXYEsljK
	 Y1hYn7S/+g7hlylGr5azldfkQqPF0PU8Xc1cpJ78TYjZZqt8WyVaogIRUPmDH0MxNFplq
	 bYFgV0FmWk0OpQMsCtWBMQyaOL1sTduIMaV+02cD5dBRCTpb/mhAVBByfw8tMxEPwZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNIr+8lw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2737F606A332;
	Wed, 16 Dec 2026 19:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNIr+8lw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE641F00936;
	Wed, 16 Dec 2026 19:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447663;
	bh=zq7BZQYmfjo2bfh6C559Fy6iUh7TbOQkDYh52QJWp9A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YNIr+8lwSml3h0cDM0BC8Yg9J9jhB2kbbRngAuMT04tl/0SbK1Ul1Aao3TMk+VjBH
	 VbbG8QY3KGVEf0O0y/4deKz1wjohQkpWGRTQNmf73ZCSpruH+mk1aZdDBaAliWxGPy
	 z8qYj4FTnBL99fgaEoBvjxV7zI9UvnVyjGinopjUcsDCD3UIa+l1A7/h1a6jWBa0Hb
	 klJZwAe9DPM4UIsx1cmAaNKgxovwVNrGKjwltmIuUMukdTG2qIkmCx/3G1iP+YYbsa
	 YD75A5sShqewDbHo+ohSN1ht5RP5JKpQyFezP+Mkxj8cunS73Md7wnBNzFWWaFDc5s
	 rXPQwO1yOfm4w==
Subject: Re: [PATCH net-next v12 3/4] net/sched: pie: correct tc_pie_xstats
 field documentation
From: netdev-bot+sashiko@kernel.org
To: hemendranaik@gmail.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, jiri@resnulli.us,
 jhs@mojatatu.com, shuah@kernel.org, donald.hunter@gmail.com, ast@fiberby.net,
 toke@redhat.com, liuhangbin@kylinos.cn, j.koeppeler@tu-berlin.de,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 vishy0777@gmail.com, tahiliani@nitk.edu.in
Date: Wed, 16 Dec 2026 19:01:02 +0000
Message-ID: <179744766216.3136.10505175391331998859@kernel.org>
In-Reply-To: <20261215185434.389210-4-hemendranaik@gmail.com>
References: <20261215185434.389210-4-hemendranaik@gmail.com>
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

- [Low] At this commit, the patch fixes the tc_pie_xstats field comments
  in include/uapi/linux/pkt_sched.h, but…

--

net/sched: pie: correct tc_pie_xstats field documentation

This commit updates the comments for struct tc_pie_xstats in the uAPI
header to match the values pie_dump_stats() exports. The delay field is
now documented in microseconds and avg_dq_rate in bytes/second.

> diff --git a/include/uapi/linux/pkt_sched.h b/include/uapi/linux/pkt_sched.h
> index 257c78013e124..1705f8ed7eb20 100644
> --- a/include/uapi/linux/pkt_sched.h
> +++ b/include/uapi/linux/pkt_sched.h
> @@ -920,9 +920,9 @@ enum {
>
>  struct tc_pie_xstats {
>  	__u64 prob;			/* current probability */
> -	__u32 delay;			/* current delay in ms */
> +	__u32 delay;			/* current delay in microseconds */
>  	__u32 avg_dq_rate;		/* current average dq_rate in
> -					 * bits/pie_time
> +					 * bytes/second
>  					 */

[Severity: Low]
The new units look correct. pie_dump_stats() reports
PSCHED_TICKS2NS(qdelay) / NSEC_PER_USEC for delay, and
avg_dq_rate * PSCHED_TICKS_PER_SEC >> PIE_SCALE for avg_dq_rate.

At this commit, though, the tc-pie-xstats struct in
Documentation/netlink/specs/tc.yaml still documents the old units:

        name: delay
        type: u32
        doc: Current delay in ms
      -
        name: avg-dq-rate
        type: u32
        doc: Current average dq rate in bits/pie-time

So after this patch, the header and the YAML spec give different units
for the same uAPI fields.

A later patch in this series, "Documentation/netlink/specs: tc: describe
fq_pie per-flow class stats", changes these to "Current delay in
microseconds" and "Current average dq rate in bytes/second". The
mismatch is therefore only present at this intermediate commit.

Would it make sense to update tc.yaml in this patch as well, so both
copies change together? The commit message currently says:

    Touch include/uapi/linux/pkt_sched.h only

Alternatively, the commit message could mention that the spec update
comes later in the series.

>  	__u32 dq_rate_estimating;	/* is avg_dq_rate being calculated? */
>  	__u32 packets_in;		/* total number of packets enqueued */

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215185434.389210-1-hemendranaik%40gmail.com
