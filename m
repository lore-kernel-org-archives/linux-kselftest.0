Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501697;
	b=otpHnF4+/xP/mqbpV3M8lZpQYAHANmiOViaOLAvMmJ3UlPD6Hcwhyu+5eIZcEinT4tI4
	 a+BFtUwUJbwcxaLmPjx2Qwq4I3QxRi43ur6/heAEL4HSfGna+dTQRoXVPRG6GR2A1VR17
	 S72TrzcEygo+JnmZgnK+NquP8n5oPpRytiuWqHl3KOj3WSFj9Qn9B192MLu6Oy3QgXTOe
	 pJEWg64Ul43/Nw6qldTgRCH1+rVylG2rQ1vP642oS962BPf47EzijGn/q0u/83iJTf/w5
	 4b54J1Y4KEFEDAaUbaMq8czJ8U4wIQkfiYdc55h1l4Vs0Z/2CORpX7s2brvsm0cDokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501697;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=+KAWSp4DNcJBJnqX0GSI7LS3Tx0lA2QaThU0xZI4eMg=;
	b=koiDKTjHIMf1iU3TtrYxp4jeEySi0swcN+fkv3EvmVD9u/yFz+I0i6So3ixqtV6ZrBPV
	 O/Ztgem5QHGdpOWrZBCfNmk8HSpxvZsuLKMpQZh7Xu0rv7pRSgyVEvQpTmgQh2TEkWAum
	 AETWUWY5U8Io1MtjNuGdLa7DofLHxQE+fzHBBjjBqvzSzmbaI7NCG522Z0eP1lGWADtwb
	 QVsuFq0GarJf0NgRdhmMNmUxZ2fwv8OBUCt2Crk++MYSG6pk13Wh6HQ8slo+JzFjeErAS
	 gXi0jdFkDnisdc1jh9MyigGZ4wjbBnLU18qf7hmucfVWZsVxXa7C6mMX1N+abA0Gh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WHxW2W3N;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012FE606A32C;
	Thu, 17 Dec 2026 10:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WHxW2W3N
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4A5A94E419FA;
	Thu, 17 Dec 2026 10:01:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E642604ED;
	Thu, 17 Dec 2026 10:01:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9C3A2103C1FB6;
	Thu, 17 Dec 2026 11:01:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797501690; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=+KAWSp4DNcJBJnqX0GSI7LS3Tx0lA2QaThU0xZI4eMg=;
	b=WHxW2W3Nqc/LgLDh1DAsI7qGdaFkjWTmrZkgGfE0WwjHqk1BdMyJe2ggRgox069AtxqMuP
	Lj95f9WCSEtX5GPo+7fDYKekHxVl9raq8y7JO8XBRVzRPlD6HyDCQonBhtlFjY3t3H2bf2
	PuelOcrl6jw+fdXgwRrxUTWwYAajKLoSEk8SIGu+jxBBLSxHGwXpsB7YQ+B/SLuC2jb/Ea
	t0dpyo5JNSURo8Xs1uXL9VaAJFTIjcBJcA0oUSs8PgqqVQzo6lGBjNs9H6K938ZB7I8GnB
	L0lnvW0DNeaqJ/35ongUiF9AUICAoEQbKQcOA7bmB7wRo4OddRXywVZ8RcIt9w==
Message-ID: <ae9a07b3-f303-4d6f-844e-9af536af622f@bootlin.com>
Date: Thu, 17 Dec 2026 11:01:13 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND net v2] selftests: drv-net: pause: ensure the link
 partner sees the link when probed
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com,
 horms@kernel.org, linux@armlinux.org.uk, skhan@linuxfoundation.org,
 bobbyeshleman@meta.com, sdf@fomichev.me, leitao@debian.org,
 matttbe@kernel.org, thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
 <179749975632.3147.10076586996979080371@kernel.org>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <179749975632.3147.10076586996979080371@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/17/26 10:29, netdev-bot+sashiko@kernel.org wrote:

>> diff --git a/tools/testing/selftests/drivers/net/hw/pause.py b/tools/testing/selftests/drivers/net/hw/pause.py
>> --- a/tools/testing/selftests/drivers/net/hw/pause.py
>> +++ b/tools/testing/selftests/drivers/net/hw/pause.py
>> @@ -108,8 +109,14 @@ def controllable_lp(cfg):
>>  
>>      wait_for_aneg(cfg, link_drop=True)
>>  
>> -    cfg.lp_controllable = int(cmd(f"cat /sys/class/net/{cfg.remote_ifname}/carrier_changes",
>> -                                  host=cfg.remote).stdout) > before
>> +    link_changed = False
>> +    end = time.monotonic() + 5
>> +    while not link_changed and time.monotonic() < end:
>> +        time.sleep(0.1)
>> +        after = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
>> +        link_changed = after > before
>> +
>> +    cfg.lp_controllable = link_changed
>>      return cfg.lp_controllable
>>  
>>  def require_controllable_lp(cfg):
> 
> [Severity: Medium]
> On the remote, carrier_changes is carrier_up_count plus
> carrier_down_count. That means the counter already moves by one as soon
> as the remote driver calls netif_carrier_off(). With this loop, after >
> before is true on that first increment, so controllable_lp() can return
> while the remote carrier is still down.
Yup, this is what we want to see, if when re trigger a renegociation, we
see the link move on the other end.

Sure the link may not have come back up but we already wait locally for the
link to be brought up, so the peer will also see that soon, it's not like
the link may be stuck down.

Note that this is only done once, the result is cached afterwards.

Maxime
