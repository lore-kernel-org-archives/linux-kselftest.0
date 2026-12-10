Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902681;
	b=rs2OrOv+3Jf0DsLnziCDOVy6ZE42VMr15f42zTwtUggLo4xLP3VQXMvsL+OMT9+u8XGX
	 wPRkTCJYjf6kDGysUtnXproObU8L+PvdI32UHfjnTOxwE+v6zPrhDcHfP1n6nw1HSl3KY
	 Y/3opYRQUxN9+ZrVeKb1nedhcza7x8zYMqBX2Sc5bHtF9gUoD4z8Ai2aqspGdMTyuImrc
	 uYUWPNrTtEoyCgi2D2f8KKvqzS/GcoEe/yIVfH3hOTH2Z+b2dPJUtDp6lGVQWavj6kW5N
	 jPAXHqETJ2nhuWua9lCoVmafY5U0rPp/G0tD9B67fsQrVbZ4xbWMbVd4Xm6iOI/6v0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
	b=v8LvhCGBLh+bjtLg9q4twoJJU8HsqGYHVNG+b8dUU+6kQD0rOwrVju+ITCqkhRW9OCLY
	 6+esKcBuEn0G+kFJhmO3EDr72730bQYYkJkVWDkOVYfvDRWeP9cq3dO0UeBeMj4gvjvpX
	 bn8asA0VhKBZjLHZPv7QhqcCT9T91XGdURU8jAL2OQK9UZA3igPJ1T01r2hOzO++db+ip
	 gen/BY04anwYvGFo6hBuTcmz+pbWcPlWIHXmJ3Yr++LoZO3iwOjWHG1f+3s16epmTYP6Z
	 zQ6Epgu3BqWuYC44WNjYWsnXxqUYPffNbOpGv2sjNA8DXhdhJ6p2dnGKkcdNPgIAATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7CD606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 11:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7CD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ERDzdExQ
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso347128eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 03:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902680; x=1797507480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=ERDzdExQ7nAfwxqaAB4UpKIBAHLQ0k1U5UHE/lF2qSBw36ZNQHLk6S+2Ql2ji2fFt0
         lnFDrwl1sd6FsbONcsSdFnkHPK1rGs7yucM7qLdIOEq3ZpO0iqyXa38QWfo8Si1VxNXK
         wACF1/6j2c3pNEWAGK4gsZMMVtI048R6PS4e/yQoja0nVChJkGsug6d5wJaiqvhxcVaN
         5icCCQN3D4LOnSQcuSoOd7JnlZDYsXWGZHaRDu4QBJv7/6YdrFWRye2cT5oCbw3ARZKH
         7B14pElK7nOM2P6HIAxvv3JcTuu1yh+Fp1ugj2LaIzJggWX2hW3/vbrZq9jaSabpj6Gp
         lUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902680; x=1797507480;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxVwvYOWZxOwoCAW/NcDl7phE2JsLIJdjdYZNlZ0pPU=;
        b=Pf4fArq8fw0Zp38AJdElwOt0nHtz7sJphfdn7wXwNFlRcQGqeEoDP3DbLZJcRBghQP
         fZRVlyZkFU/QmZlm4Hx8WegT/gjIMreiIDnEF8qRIcMea9gEXdZQm5CwGl+O7JJxMoaK
         UDEiet2yufE2/eEGqUuz0KMPjGkFYw3a3idcOXFVMW4PB+Q5pTa/e/WZ9Z9pY0wFQ3Md
         PYnpv8I6IATYWjomzQaVNI0UxJF+w+OeNS/mgynSKXxYJaivZbl7I3A8ISEtgKJ09kk/
         6sQqv47mHCLADb97r/1VsGdPtWffkPNX46ArISuWra81Qe4L+f0u+M3VXeV1AEPBF+GP
         HWkQ==
X-Forwarded-Encrypted: i=1; AL+hErFyPAlV2rauArtfibVAw398G0aq61q5VLF/jrW576WEBc3y89vsn9ReuZTx3eCo6ncV7fawatX82k0y8FrfKeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU5+neilTE9PrdhcVa5mLclTXsJLJNTNtIGKtXoGW6b1C2az7h
	VBIXHTXC0GkqYkogsUIPJT7pV/ljJ2/v+pNQkQTIoo86Sw81xywPisE=
X-Gm-Gg: AZFdTZcZmmWO5nNK/d4e2Fj7TJ0S84FQ9maEkhbQ4uCWCdqz7s5BxO2fyzzi1ePpDbG
	6TK2g3VdJyjl+gJADBvjRXo77U9FI/mdO1OVT81sowMR86eL4bGsB7J92s3hgbvkB0xOxLLtPxP
	Ai+AIqQ5L5AtN1HpoHMz87Y5gyY2XtUAxb365chEIh/0kmQkGCtX5L3ty4g3U7KgpnLKeEvPrgI
	ehpVTjyckEI1IAjjgjiVZIX5x9LF+zMMWcD82P8UPwAP4lZjqLsLMowoUz32kktR2H5bVukmriU
	XT8977jJTTmA0w6HN13r2VbGZUlnpfWYRKPwlU5VlWXLZrfXqYtUio4ocJ+XNBrUGshiHFaL2fl
	HkuVxIIQyDFRob+qhbb8a4fWy644s8RaYKcRKPo497/gqurYzk7dfocfIuG4rJm4bk+HnBNDWIy
	H+1MQVGBB1iRtys0T3TwGn4ZX04w9qPjGody0uiKw9QE3vn8Dfqq91J25oEYosCeSIh6mPBdz/6
	AwV3Ep8irBOWvS7yK9SSK7laYJsPbyCQOIMLgokE1TH9mXIc6UoqyQ4L5J4XfyYCFuMuaUCWNri
	onbikTbDG3hSSWd3EjOxqrQ=
X-Received: by 2002:a05:7300:ce09:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-389bc225995mr5140701eec.3.1796902680259;
        Thu, 10 Dec 2026 03:38:00 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:7eb::ca:1f3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm21888328eec.22.2026.12.10.03.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:37:59 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5] selftests: net: add tests for the QRTR socket family
Date: Thu, 10 Dec 2026 17:07:26 +0530
Message-ID: <20261210113730.31109-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179684187452.3148.12429880689347798825@kernel.org>
References: <20261207034410.311191-1-muralikrishna2444b@gmail.com> <179684187452.3148.12429880689347798825@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 06:44:34PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On Qualcomm boards with an IPA modem, the new qrtr_endpoint
>   selftest resets the IPA driver's modem QMI state on every run,…

Right. The bug is in ipa_server_bye(), which acts on a BYE from any
node. The fix is on the list [1]: it ignores a BYE that arrives before
the modem's QMI service is known, and any BYE from a node other than the
modem's, so it covers the handshake window too. v6 will say this in the
commit message instead of below the ---. I'd rather not detect IPA in
the test itself.

> - [Low] The comment on bind_unprivileged_port in
>   tools/testing/selftests/net/qrtr/qrtr_sock.c states a rule that is…

Right, the port is compared as a signed int. v6 will limit the comment
to ports up to 0x7fffffff.

[1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@gmail.com

pw-bot: cr
