Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610853;
	b=ESsDiSCxGPa0SoIF5LNzj/2Ud4s0iAA1tZqY7a0UANs/i/g/7WEPqwuNgzpXhWUSfq9r
	 apFhpcC+g5IxcHBKwuQjM+FzP5TpOwTkivhrYo9aCYpNnmVDRQJVGqs2XdmB/5mwiTXUw
	 svEi1hoJge4O/m4VkywGf5DOoB6MF9iJg61t0ocf3lr5mG+vWRr/c9TcqestQ0l+2jJha
	 73RzWq2TYTnrITthHtgigL4+X3B4IjTToth18BTN/uMO2HyHzrv1JktZyGvE9EotFiIEl
	 TFdW7JxeaoenbHv4yNnypqUIy7Llp6EH1aiLIsfGJ91dFU2ikFVvF4OgfkHJl2UhwJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=vBzHKE2dHkpYa8tTP5/qCSlrjSNGRIjGfD3UPGCNkHc=;
	b=U0tFUXuJeboud1ZfCE7U1gg4zGcx5TYtLECV7iB+/gkcLMO4f4UmDXzyxrhzXfD0jS0l
	 u9fbFieb9dqfRSGc+TYxdoYXl6kAmd5ftuhSXHcMLE3fP4ezkLjtEFG1pQXSVkXsfl/Vm
	 9YBkfsaYu0xSjf7ZdXNuuqBUAQ/VCRVHc0/fmUsmNwGvG4br3AtOVadl+farKP6u2IKUW
	 /Cjxs41JODsLOrknY28op/na8rpUAIWPp2NAh7GmTTst1TOkQT1q+lf3RL1zeAtSbCmR7
	 IcYEPFfI7SIH5J6NYm+tds2AMY9ya52E27KzrTE3LzOF1HpEDUSDL7tD196YIrGZDnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EEt5IkbA;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B382606A321
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 02:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B382606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EEt5IkbA
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e2a69fd42so54512651cf.3
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 18:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796610851; x=1797215651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vBzHKE2dHkpYa8tTP5/qCSlrjSNGRIjGfD3UPGCNkHc=;
        b=EEt5IkbAZimFzx/jIdJaCEgXXJvZZ4xQYcm5IqTAPM0dIK/7aMCd7HN/WEoOp2FRT1
         wjfLbDTiH4F6R8sIjNUTPndy6Q2iieDp0tt300k9JhpOxSWR9pkSYD8WCdcHDT3vpD0c
         4REoT6xGfIhkMdwlf1cdbFZnQWhicepUcTJFvMuyhUeZoYQSbP2zgWp2rzhBa9ooFw9S
         cFdITPUPvZ6GhHqhTGPKGUH0OpE0/pdgbaHnIWITaZIlsjs3VcgtRiW+Kww9G4D72DcA
         iGdxAQv2LrFdigkdK0WES7mok/7BoiF2q0VdH7Xpiz0SBqDAOtwk3A4r6utPW0HJq8oy
         BZgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610851; x=1797215651;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBzHKE2dHkpYa8tTP5/qCSlrjSNGRIjGfD3UPGCNkHc=;
        b=Msy7D35A4hYAOYfcx37aEKYd9r17XshON6/0U8G0arJ2bYXG0Et1Nrapvyd2OVMjH3
         hzJ9irAD+flcV0tKbQR+4jOU550O1HM8MFADX2w+LLVNlPg6xcDtbTYzsagK8e8HPwmH
         GgGu20opR+pdnK5ZGkwSvdwhFPPxaDRugIh6o1FJr6vo2FlUM6l9pUvWi3ZLByF7QLDW
         Ft7Ow2HlHL2OR8+weX8qkv7WPHmy4/nX56QAK9ZXXPP1mPhKBb5TpCF/AJwpEdG5XdTk
         fQ/K+BPZLoU8ndZgbX5LJbGeUU59cUnMbGrNbOYl+csJ3Q1BRf1lj2/Hb78LtBnu/EvO
         lCRQ==
X-Forwarded-Encrypted: i=1; AL+hErHGjGq+MZS748gLg2NZU2gsRikaDRBY6bKGdRukQZ3qLLlxabpIAAfNG4W1qOGXkzv9646remQo2L5dPhRF1RI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UxOfefqvYWt1jX5mGYULdKH6NqfOzx6vTS4ve++OoscSbe36G
	IbSCp19D1KXIX74q3R7baT7E3GjrtJlwlxLVwQhzXZsDkT4zoMvRkwZ/+bWiNj0ftqyg/WWHyuC
	T0m+k8/9nBA==
X-Received: from qvbev5.prod.google.com ([2002:a05:6214:a85:b0:91f:9071:a1ab])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1aa4:b0:55d:3689:913
 with SMTP id d75a77b69052e-55e38f91bd0mr131425911cf.77.1796610850798; Sun, 06
 Dec 2026 18:34:10 -0800 (PST)
Date: Sun, 06 Dec 2026 21:34:10 -0500
In-Reply-To: <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130174609.314114-1-sdf.kernel@gmail.com> <87bj75zanl.fsf@all.your.base.are.belong.to.us>
 <axBjnrzbdiNAjumX@devvm16445.scu0.facebook.com>
Message-ID: <willemb.e46ec01c2fea@google.com>
Subject: Re: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and
 add RR
From: willemb@google.com
To: Stanislav Fomichev <sdf.kernel@gmail.com>, 
	"=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com, 
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch, 
	edumazet@kernel.org, shuah@kernel.org, sdf@fomichev.me, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

U3RhbmlzbGF2IEZvbWljaGV2IHdyb3RlOg0KPiBPbiAxMi8wMSwgQmrDtnJuIFTDtnBlbCB3cm90
ZToNCj4gPiBTdGFuaXNsYXYgRm9taWNoZXYgPHNkZi5rZXJuZWxAZ21haWwuY29tPiB3cml0ZXM6
DQo+ID4NCj4gPiA+IEZyb206IFN0YW5pc2xhdiBGb21pY2hldiA8c2RmQGZvbWljaGV2Lm1lPg0K
PiA+ID4NCj4gPiA+IFJlY2VudGx5IGFkZGVkIGlwZXJmIHRocm91Z2hwdXQgcnVucyAoOTE4Njk2
LTkyNDE2NikgaGF2ZSBub3QgYmVlbiAgDQo+IHN0YWJsZToNCj4gPiA+DQo+ID4gPiAgIGt0YXAt
bWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2
YWx1ZSI6OTkuNjA1MDgzMDUyMDEyNzl9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4g
eyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6OTAuNjU4MTY4NTE0
MzAwMDZ9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwi
bmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6OTIuMDI3OTU2MjE4NzIzNzl9DQo+ID4gPiAgIGt0
YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQi
LCJ2YWx1ZSI6OTguNzg4NjMzNjU3MTQ3NDd9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICAN
Cj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6MTAzLjM4MTU3
MTk1ODA4NzQ4fQ0KPiA+ID4gICBrdGFwLW1ldHJpYy1qc29uOiAgDQo+IHsiZ29hbCI6ImhpZ2hl
ciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjkzLjY0MTM3MjM5MDIxMTA2fQ0KPiA+ID4g
ICBrdGFwLW1ldHJpYy1qc29uOiAgDQo+IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdo
cHV0IiwidmFsdWUiOjEwMS43MzU3ODAzNTQ2Mzc3M30NCj4gPiA+ICAga3RhcC1tZXRyaWMtanNv
bjogIA0KPiB7ImdvYWwiOiJoaWdoZXIiLCJuYW1lIjoidGhyb3VnaHB1dCIsInZhbHVlIjo3OC4x
NTMwNDIyMzA3NzQyMn0NCj4gPiA+ICAga3RhcC1tZXRyaWMtanNvbjogIA0KPiB7ImdvYWwiOiJo
aWdoZXIiLCJuYW1lIjoidGhyb3VnaHB1dCIsInZhbHVlIjoxMDMuNzk1MzY1ODc4MTgwNDN9DQo+
ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRo
cm91Z2hwdXQiLCJ2YWx1ZSI6OTEuNDg4NDMwMTcyMzc2OTJ9DQo+ID4gPiAgIGt0YXAtbWV0cmlj
LWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6
NzUuMjc4ODUxODc3MTgyNTl9DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2Fs
IjoiaGlnaGVyIiwibmFtZSI6InRocm91Z2hwdXQiLCJ2YWx1ZSI6MTAzLjUzMjMwMzMyMDU1MzV9
DQo+ID4gPiAgIGt0YXAtbWV0cmljLWpzb246ICANCj4geyJnb2FsIjoiaGlnaGVyIiwibmFtZSI6
InRocm91Z2hwdXQiLCJ2YWx1ZSI6OTIuMDQyODQ1OTk4MzI4MDV9DQo+ID4NCj4gPg0KPiA+IE5p
Y2UgZ2V0dGluZyBSUiBzdGF0cyBpbiEgQ3VyaW91czsgdGhlIGtwZXJmIGNvcHkgcnVucywgYXJl
IHRoZXkgYXMNCj4gPiBzdGFibGUgYXMgdGhlIGRldm1lbSBydW5zIG5vdz8NCj4gPg0KPiA+IEZv
ciB0aGUgc2VyaWVzOg0KPiA+IFJldmlld2VkLWJ5OiBCasO2cm4gVMO2cGVsIDxiam9ybkBrZXJu
ZWwub3JnPg0KDQo+IFRoYW5rcyBmb3IgdGhlIHJldmlldyEgRm9yIHRoZSBsYXN0IDMgcnVucyAo
OTM2NjQ4IDkzNjE2OSA5MzU2ODgpLA0KPiB0aGUgY29weSBydW5zIGxvb2sgbW9yZSBzdGFibGU6
DQoNCj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJv
dWdocHV0IiwidmFsdWUiOjgzLjY2M30NCj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6
ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjg0LjQzMn0NCj4gIyAjIGt0YXAt
bWV0cmljLWpzb246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUi
OjgzLjk2Nn0NCg0KPiBaZXJvY29weSBub3Qgc28gbXVjaDoNCj4gIyAjIGt0YXAtbWV0cmljLWpz
b246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjY2LjYzM30N
Cj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6ImhpZ2hlciIsIm5hbWUiOiJ0aHJvdWdo
cHV0IiwidmFsdWUiOjY2LjI5M30NCj4gIyAjIGt0YXAtbWV0cmljLWpzb246IHsiZ29hbCI6Imhp
Z2hlciIsIm5hbWUiOiJ0aHJvdWdocHV0IiwidmFsdWUiOjc4LjY2fQ0KDQo+IEFuZCB6ZXJvY29w
eSBiZWluZyBzbG93ZXIgdGhhbiB0aGUgY29weSBpcyBzb21ldGhpbmcgdGhhdCBuZWVkcyB0bw0K
PiBiZSBmaXhlZCBhbnl3YXkuIFplcm9jb3B5IG5lZWRzIGEga2VybmVsIGZpeA0KPiAoaHR0cHM6
Ly9naXRodWIuY29tL2ZhY2Vib29rZXhwZXJpbWVudGFsL2twZXJmL3B1bGwvNDYpIGFuZCBhIGhv
c3QNCj4gc2V0dXAgKHdoaWNoIEknbSBnb25uYSBmb2xsb3cgdXAgc2VwYXJhdGVseSkuDQoNCkkn
bSBhZnJhaWQgdGhpcyBoYXMgYSBjb25mbGljdCBvbiBjdXJyZW50IG5ldC1uZXh0LiBQbGVhc2Ug
cmViYXNlIGFuZA0KcmVzdWJtaXQuDQo=
