Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1396.1796234902939585528
 for <meta-ti@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 10:08:23 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 069E140B88;
	Wed,  2 Dec 2026 18:08:22 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id eZPZxwTAQG_M; Wed,  2 Dec 2026 18:08:21 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id ADDC94086E;
	Wed,  2 Dec 2026 18:08:18 +0000 (UTC)
Received: by mail.denix.org (Postfix, from userid 1000)
	id C72AF176264; Wed,  2 Dec 2026 13:08:17 -0500 (EST)
Date: Wed, 2 Dec 2026 13:08:17 -0500
From: Denys Dmytriyenko <denis@denix.org>
To: reatmon@ti.com
Cc: Praneeth Bajjuri <praneeth@ti.com>,
	Denys Dmytriyenko <denys@konsulko.com>,
	meta-ti@lists.yoctoproject.org
Subject: Re: [meta-ti][wrynose][PATCH v3 3/3] ti-bsp: Add initial ti-7_3
 support
Message-ID: <20261202180817.GK6542@denix.org>
References: <20261201200609.714145-1-reatmon@ti.com>
 <20261201200609.714145-3-reatmon@ti.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201200609.714145-3-reatmon@ti.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
List-Id: <meta-ti.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-ti@lists.yoctoproject.org>; Wed, 02 Dec 2026 18:08:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-ti/message/20599

On Tue, Dec 01, 2026 at 02:06:08PM -0600, Ryan Eatmon via meta-ti wrote:
> We are preparing for our next LTS release, this version is not the default yet.
> 
> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
> ---
>  meta-ti-bsp/conf/machine/include/ti-bsp.inc | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/meta-ti-bsp/conf/machine/include/ti-bsp.inc b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
> index d9f59159..c55120de 100644
> --- a/meta-ti-bsp/conf/machine/include/ti-bsp.inc
> +++ b/meta-ti-bsp/conf/machine/include/ti-bsp.inc
> @@ -3,7 +3,7 @@
>  # preferences for kernel, bootloader and graphics components, as
>  # well as a dedicated machine override.
>  
> -# Supported options are: mainline, next, ti-6_18, ti-6_12, ti-6_6
> +# Supported options are: mainline, next, ti-7_3,ti-6_18, ti-6_12, ti-6_6
>  TI_PREFERRED_BSP ??= "ti-6_18"
>  
>  # Use bsp-* namespace for overrides
> @@ -33,6 +33,21 @@ BSP_BOOTLOADER_VERSION:bsp-next = "%"
>  # GC320 support requires out-of-tree drivers not yet available in next
>  MACHINE_FEATURES:remove:bsp-next = "gc320"
>  
> +# ==========
> +# ti-7_3
> +# TI staging kernel 7.3, u-boot 2027.01
> +# ==========
> +BSP_KERNEL_PROVIDER:bsp-ti-7_3 = "linux-ti-staging"
> +BSP_KERNEL_VERSION:bsp-ti-7_3 = "7.3%"
> +BSP_BOOTLOADER_PROVIDER:bsp-ti-7_3 = "u-boot-ti-staging"
> +BSP_BOOTLOADER_VERSION:bsp-ti-7_3 = "2027.01%"

Does it mean graphics support from 6.18 works for 7.3?
Or should it be disabled, as previously?

Same question for gc320 - has it get ported to 7.3?


> +BSP_SGX_DRIVER_PROVIDER:bsp-ti-7_3 = "ti-sgx-ddk-km"
> +BSP_SGX_DRIVER_VERSION:bsp-ti-7_3 = "1.17%"
> +BSP_ROGUE_DRIVER_PROVIDER:bsp-ti-7_3 = "ti-img-rogue-driver"
> +BSP_ROGUE_DRIVER_VERSION:bsp-ti-7_3 = "26%"
> +BSP_MESA_PVR_VERSION:bsp-ti-7_3 = "25%"
> +
>  # ==========
>  # ti-6_18
>  # TI staging kernel 6.18, u-boot 2026.01
> -- 
> 2.43.0
